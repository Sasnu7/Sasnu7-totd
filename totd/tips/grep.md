### Command: grep

The `grep` command searches through text or files for lines that match a specific pattern. It is incredibly useful for finding specific settings in large configuration files.

**Common Usage:**
To find where the virtual host port is defined in an Apache config file:
`grep "VirtualHost" /etc/apache2/sites-available/000-default.conf`

*Pro Tip:* Add the `-i` flag to make your search case-insensitive!
