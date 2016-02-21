From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb build failed on darwin
Date: Sun, 21 Feb 2016 03:49:39 +0000
Message-ID: <11863.c186735518@nixpkgs.nixlore.dev>
In-Reply-To: <11863@nixpkgs.nixlore.dev>
References: <11863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11863#issuecomment-186735518
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga there is still the message "warning: there are multiple derivations".

```
building path(s) ‘/nix/store/5fl1dbcad8vglvb23lf24a0w2ljzyzy6-user-environment’
Wide character in die at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
collision between ‘/nix/store/r1zq9134sv7fr80visjfjsq4dicm0hhr-mariadb-10.1.9-lib/bin/mysql_config’ and ‘/nix/store/if7s813ljllb68sq7mrpvirvaxc421gi-mariadb-10.1.9/bin/mysql_config’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/891lz2fw21fjabv3sbsd544wi2kxkmp8-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/891lz2fw21fjabv3sbsd544wi2kxkmp8-user-environment.drv’ failed
```
