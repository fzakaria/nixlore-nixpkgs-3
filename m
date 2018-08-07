From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 07:04:19 +0000
Message-ID: <44571.c410955568@nixpkgs.nixlore.dev>
In-Reply-To: <44571@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#issuecomment-410955568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44571&attempt_id=3d113039-38bd-4afe-be95-2338c8d2d5db)

Attempted: python2.pkgs.pymysql, python3.pkgs.pymysql, mycli

Partial log (click to expand)
```
/build/PyMySQL-0.9.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4yb8pfq4kqc9avfk2ymrcc4bv980zavd-python3.6-PyMySQL-0.9.2
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4yb8pfq4kqc9avfk2ymrcc4bv980zavd-python3.6-PyMySQL-0.9.2/lib
patching script interpreter paths in /nix/store/4yb8pfq4kqc9avfk2ymrcc4bv980zavd-python3.6-PyMySQL-0.9.2
checking for references to /build in /nix/store/4yb8pfq4kqc9avfk2ymrcc4bv980zavd-python3.6-PyMySQL-0.9.2...
/nix/store/bbbkb80zv0fyhni3kiv1hfnv5dnkyyww-python2.7-PyMySQL-0.9.2
/nix/store/4yb8pfq4kqc9avfk2ymrcc4bv980zavd-python3.6-PyMySQL-0.9.2
/nix/store/dy690ly2vx812hrh2v5yvyq3m9r639sx-mycli-1.17.0
```
