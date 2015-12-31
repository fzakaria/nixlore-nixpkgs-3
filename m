From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb build failed on darwin
Date: Thu, 31 Dec 2015 21:30:57 +0000
Message-ID: <11863.c168250878@nixpkgs.nixlore.dev>
In-Reply-To: <11863@nixpkgs.nixlore.dev>
References: <11863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11863#issuecomment-168250878
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes

```
imac:~ davidak$ nix-env -e mariadb -f ~/code/nixpkgs/
imac:~ davidak$ nix-env -q
cacert-20140715
nix-1.10
imac:~ davidak$ nix-env -i mariadb -f ~/code/nixpkgs/
warning: there are multiple derivations named ‘mariadb-10.1.9’; using the first one
installing ‘mariadb-10.1.9’
building path(s) ‘/nix/store/4daa67vbh1caksbf7pgf3qkz8adhnb2x-user-environment’
Wide character in die at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
collision between ‘/nix/store/cwxl2c21g4qrpz405440057wzyjqjmhn-mariadb-10.1.9-lib/bin/mysql_config’ and ‘/nix/store/a9m2zkq8wgrh3p8w10f1dndf7fffpljn-mariadb-10.1.9/bin/mysql_config’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/kgrxi3hl971485s4bxldn0mwjp50za51-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/kgrxi3hl971485s4bxldn0mwjp50za51-user-environment.drv’ failed
```
