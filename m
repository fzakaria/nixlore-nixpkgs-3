From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.15.1 -> 1.15.2
Date: Fri, 03 Aug 2018 22:36:06 +0000
Message-ID: <44431.c410393383@nixpkgs.nixlore.dev>
In-Reply-To: <44431@nixpkgs.nixlore.dev>
References: <44431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44431#issuecomment-410393383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44431&attempt_id=40cab67f-2483-47d1-9586-f7faa143edf4)

Attempted: nginxMainline

Partial log (click to expand)
```
test -d '/nix/store/vrpkfgy5nw72qpszp637z7ykv6ncvl86-nginx-1.15.2/logs' \
        || mkdir -p '/nix/store/vrpkfgy5nw72qpszp637z7ykv6ncvl86-nginx-1.15.2/logs'
make[1]: Leaving directory '/build/nginx-1.15.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vrpkfgy5nw72qpszp637z7ykv6ncvl86-nginx-1.15.2
shrinking /nix/store/vrpkfgy5nw72qpszp637z7ykv6ncvl86-nginx-1.15.2/bin/nginx
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vrpkfgy5nw72qpszp637z7ykv6ncvl86-nginx-1.15.2/bin
patching script interpreter paths in /nix/store/vrpkfgy5nw72qpszp637z7ykv6ncvl86-nginx-1.15.2
checking for references to /build in /nix/store/vrpkfgy5nw72qpszp637z7ykv6ncvl86-nginx-1.15.2...
```
