#!/bin/bash
cat << 'EOF' > /Users/kullu/Documents/work/rbac/adminer-editor-setup/login-servers.php
<?php
/** Adminer Plugin: Auto-login & Dynamic Skin Selector (v2) */
class AdminerCustomizer {
    private \$servers = [
        'gatekeeper-postgres-1' => ['username' => 'postgres', 'password' => 'password'],
        'mysql-no-ssl' => ['username' => 'root', 'password' => 'root']
    ];

    /** Inject dynamic CSS for skin switching */
    function head() {
        \$design = \$_GET["design"] ?? '';
        if (\$design && (\$design !== 'default')) {
            echo '<link rel="stylesheet" type="text/css" href="https://cdn.jsdelivr.net/gh/vrana/adminer@master/designs/' . htmlspecialchars(\$design) . '/adminer.css">';
        }
        ?>
        <style>
            .custom-selector { margin-top: 20px; padding: 15px; background: #f9f9f9; border: 1px solid #ddd; border-radius: 8px; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; }
            .custom-selector strong { color: #333; display: block; margin-bottom: 10px; font-size: 14px; border-bottom: 1px solid #eee; padding-bottom: 5px; }
            .skin-btn { text-decoration: none; color: #1976d2 !important; padding: 4px 8px; border: 1px solid #1976d2; border-radius: 4px; margin: 2px; display: inline-block; font-size: 12px; transition: all 0.2s; }
            .skin-btn:hover { background: #1976d2; color: #fff !important; }
            .skin-active { background: #1976d2; color: #fff !important; font-weight: bold; }
            .db-link { color: #1976d2; text-decoration: none; line-height: 2; display: block; }
            .db-link:hover { text-decoration: underline; }
        </style>
        <?php
        return true;
    }

    function login(\$login, \$password) { return true; }

    function credentials() {
        \$server = \$_GET["pgsql"] ?? \$_GET["server"] ?? 'gatekeeper-postgres-1';
        if (isset(\$this->servers[\$server])) {
            return [\$server, \$this->servers[\$server]['username'], \$this->servers[\$server]['password']];
        }
        return ['gatekeeper-postgres-1', 'postgres', 'password'];
    }

    function loginFormField(\$name, \$heading, \$value) {
        if (\$name === 'db') {
            \$currentDesign = \$_GET["design"] ?? 'default';
            
            echo '<div class="custom-selector">';
            
            // Database Quick Access
            echo "<strong>Quick Access</strong>";
            echo '<a class="db-link" href="?pgsql=gatekeeper-postgres-1&username=postgres&db=gatekeeper&design=' . \$currentDesign . '">Gatekeeper (Postgres)</a>';
            echo '<a class="db-link" href="?pgsql=gatekeeper-postgres-1&username=postgres&db=permify&design=' . \$currentDesign . '">Permify (Postgres)</a>';
            echo '<a class="db-link" href="?server=mysql-no-ssl&username=root&db=datamanager&design=' . \$currentDesign . '">Datamanager (MySQL)</a>';
            
            echo "<br><strong>Choose Skin</strong>";
            \$skins = [
                'default' => 'Default',
                'dracula' => 'Dracula',
                'nette' => 'Nette',
                'flat' => 'Flat',
                'pira' => 'Pira',
                'win98' => 'Windows 98'
            ];
            
            foreach (\$skins as \$id => \$label) {
                \$url = \$_SERVER['REQUEST_URI'];
                if (strpos(\$url, 'design=') !== false) {
                    \$url = preg_replace('/design=[^&]*/', 'design=' . \$id, \$url);
                } else {
                    \$url .= (strpos(\$url, '?') !== false ? '&' : '?') . 'design=' . \$id;
                }
                \$activeClass = (\$currentDesign === \$id) ? 'skin-active' : '';
                echo "<a href=\"\$url\" class=\"skin-btn \$activeClass\">\$label</a>";
            }
            
            echo '</div>';
        }
    }
}
return new AdminerCustomizer;
EOF
