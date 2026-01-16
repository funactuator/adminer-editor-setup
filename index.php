<?php
/** Set predefined login credentials for auto-login */
return new AdminerLoginServers([
    'gatekeeper-postgres-1' => [
        'server' => 'gatekeeper-postgres-1',
        'driver' => 'pgsql',
        'username' => 'postgres',
        'password' => 'password',
        'databases' => ['gatekeeper', 'permify']
    ],
    'mysql-no-ssl' => [
        'server' => 'mysql-no-ssl',
        'driver' => 'server',
        'username' => 'root',
        'password' => 'root',
        'databases' => ['datamanager']
    ]
]);

class AdminerLoginServers {
    private $servers;
    
    function __construct($servers) {
        $this->servers = $servers;
    }
    
    function loginForm() {
        ?>
        <table cellspacing="0">
        <tr><th><?php echo 'System' ?><td><?php echo html_select("auth[driver]", [
            'server' => 'MySQL/MariaDB',
            'pgsql' => 'PostgreSQL'
        ], DRIVER) ?>
        <tr><th><?php echo 'Server' ?><td><input name="auth[server]" value="<?php echo h($_GET["server"] ?? 'gatekeeper-postgres-1') ?>" title="hostname[:port]" placeholder="localhost" autocapitalize="off">
        <tr><th><?php echo 'Database' ?><td><input name="auth[db]" value="<?php echo h($_GET["db"] ?? 'gatekeeper') ?>">
        </table>
        <p><input type="submit" value="<?php echo 'Login' ?>">
        <?php
        echo "<p style='background: #e8f5e9; padding: 10px; border-radius: 4px;'>";
        echo "<strong>Quick Access:</strong><br>";
        echo "• <a href='?pgsql=gatekeeper-postgres-1&username=postgres&db=gatekeeper'>Gatekeeper (PostgreSQL)</a><br>";
        echo "• <a href='?pgsql=gatekeeper-postgres-1&username=postgres&db=permify'>Permify (PostgreSQL)</a><br>";
        echo "• <a href='?server=mysql-no-ssl&username=root&db=datamanager'>Datamanager (MySQL)</a>";
        echo "</p>";
        return true;
    }
    
    function login($login, $password) {
        // Auto-login with predefined credentials
        return true;
    }
    
    function credentials() {
        $server = $_GET["server"] ?? $_GET["pgsql"] ?? 'gatekeeper-postgres-1';
        
        foreach ($this->servers as $name => $config) {
            if ($server === $config['server']) {
                return [$server, $config['username'], $config['password']];
            }
        }
        
        // Fallback to PostgreSQL
        return ['gatekeeper-postgres-1', 'postgres', 'password'];
    }
}
