From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cli mode PHP has no default configuration file
Date: Thu, 03 Sep 2015 02:56:52 +0000
Message-ID: <9625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9625
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

cli mode PHP has no default configuration file set:

```
nix-shell -p php --pure
php --ini
Configuration File (php.ini) Path: /nix/store/fmwdjsmrkx9zlcf950mxhd9wkhi9wc3c-php-5.6.12/etc
Loaded Configuration File:         (none)
Scan for additional .ini files in: /etc
Additional .ini files parsed:      (none)
```

Setting a [PHPRC](http://php.net/manual/en/configuration.file.php) environment variable to `php-recommended.ini` could be a solution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9625
