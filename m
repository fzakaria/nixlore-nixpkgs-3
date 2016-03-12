From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Apache HTTP/2
Date: Sat, 12 Mar 2016 18:43:04 +0000
Message-ID: <13857.c195784172@nixpkgs.nixlore.dev>
In-Reply-To: <13857@nixpkgs.nixlore.dev>
References: <13857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13857#issuecomment-195784172
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating build failures:

```
error: build of
‘/nix/store/346bkbpj9wmcqw4jlp86zmxl5c6379np-perl-libapreq2-2.13.drv’
‘/nix/store/4i72v4lzpfysqxx3m3sx48afjd2sa2x9-xapian-bindings-1.0.23.drv’
‘/nix/store/83k2admbpm4jnf8xcjas9lqphscm2k4h-hhvm-3.6.0.drv’
‘/nix/store/i0lvh3m839gm274y641wd80avcvlagc8-php-redis-2.2.7.drv’
‘/nix/store/yv0j1l234ikq55jv3xm428lxl91ym0sa-xapian-bindings-1.2.8.drv’ failed
The invocation of "nix-build --keep-going -A php56Packages.memcache -A php70Packages.memcached -A php56Packages.redis -A php55Packages.imagick34 -A php56Packages.xcache -A php56Packages.xdebug -A php70Packages.zmq -A php55Packages.apcu -A perlPackages.mod_perl2 -A php -A php70Packages.redis22 -A php55Packages.xdebug24 -A php55Packages.imagick -A php70Packages.imagick -A apacheHttpd -A php56Packages.zmq -A php56Packages.memcached -A php55Packages.zmq -A php56Packages.imagick -A limesurvey -A php56Packages.composer -A xapianBindings10 -A modsecurity_standalone -A php55Packages.redis -A php56Packages.phpcs -A php55 -A php70Packages.apcu -A php70Packages.composer -A php56Packages.imagick34 -A php56Packages.xdebug24 -A mod_wsgi -A php70Packages.phpcs -A mod_python -A arcanist -A xapianBindings -A tomcat_connectors -A yle-dl -A php56Packages.geoip -A php55Packages.phpcs -A php56Packages.apcu -A php55Packages.xcache -A php55Packages.composer -A php55Packages.memcached -A perlPackages.GoferTransporthttp -A hhvm -A php55Packages.geoip -A php70Packages.redis -A php55Packages.xdebug -A mod_fastcgi -A php55Packages.memcache -A drush -A php70 -A nagios -A php70Packages.xdebug -A perlPackages.libapreq2 /home/zimbatm/.nox/nixpkgs" failed

```
