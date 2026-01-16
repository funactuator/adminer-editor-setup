<?php
/** Adminer Plugin: Auto-login with predefined credentials */

class AdminerLoginServers {
    private $servers = [
        'gatekeeper-postgres-1' => ['username' => 'postgres', 'password' => 'password'],
        'mysql-no-ssl' => ['username' => 'root', 'password' => 'root']
    ];
    
    function login($login, $password) {
        // Auto-login - accept any credentials and use predefined ones
        return true;
    }
    
    function credentials() {
        // Determine server from URL parameters
        $server = $_GET["pgsql"] ?? $_GET["server"] ?? 'gatekeeper-postgres-1';
        
        // Return predefined credentials
        if (isset($this->servers[$server])) {
            return [$server, $this->servers[$server]['username'], $this->servers[$server]['password']];
        }
        
        // Default to gatekeeper PostgreSQL
        return ['gatekeeper-postgres-1', 'postgres', 'password'];
    }
    
    function loginFormField($name, $heading, $value) {
        // Add quick links after the login form
        if ($name == 'db') {
            echo '<div style="margin-top: 20px; padding: 10px; background: #e8f5e9; border: 1px solid #4caf50; border-radius: 4px;">';
            echo '<strong style="color: #2e7d32;">Quick Access Links:</strong><br><br>';
            echo '• <a href="?pgsql=gatekeeper-postgres-1&username=postgres&db=gatekeeper" style="color: #1976d2; text-decoration: none;">Gatekeeper Database (PostgreSQL)</a><br>';
            echo '• <a href="?pgsql=gatekeeper-postgres-1&username=postgres&db=permify" style="color: #1976d2; text-decoration: none;">Permify Database (PostgreSQL)</a><br>';
            echo '• <a href="?server=mysql-no-ssl&username=root&db=datamanager" style="color: #1976d2; text-decoration: none;">Datamanager Database (MySQL)</a>';
            echo '</div>';
        }
    }
}

return new AdminerLoginServers;
