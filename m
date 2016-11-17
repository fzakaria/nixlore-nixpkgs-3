From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP fails to build on Debian
Date: Thu, 17 Nov 2016 11:36:55 +0000
Message-ID: <20491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20491
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
...
checking for LDAP support... yes
checking for LDAP Cyrus SASL support... /nix/store/5mfw60742kf18wlsd6f72d3pzm6bjxcr-cyrus-sasl-2.1.26-dev
checking size of long int... 8
configure: error: Cannot find ldap libraries in /usr/lib.
builder for ‘/nix/store/jsgb3gdcqhmmcav7qfc5k0kxn7703nrv-php-5.6.27.drv’ failed with exit code 1
...
```

### Steps to reproduce
Build PHP on non-NixOS. Both PHP 5.6 and PHP 7 fail to build for the same reason.


## Technical details

* System: Debian
* Nixpkgs version: 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20491
