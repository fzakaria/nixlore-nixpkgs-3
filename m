From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.3.3 -> 2.3.4
Date: Wed, 22 Aug 2018 21:06:36 +0000
Message-ID: <45482.c415180116@nixpkgs.nixlore.dev>
In-Reply-To: <45482@nixpkgs.nixlore.dev>
References: <45482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45482#issuecomment-415180116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45482&attempt_id=a06b688c-cf4d-499b-b6cd-b4bb55405657)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/mlz2zx601y6q92mg2qm75gf0ia2fp1jq-keepassxc-2.3.4/bin/keepassxc
shrinking /nix/store/mlz2zx601y6q92mg2qm75gf0ia2fp1jq-keepassxc-2.3.4/bin/keepassxc-proxy
shrinking /nix/store/mlz2zx601y6q92mg2qm75gf0ia2fp1jq-keepassxc-2.3.4/bin/keepassxc-cli
gzipping man pages under /nix/store/mlz2zx601y6q92mg2qm75gf0ia2fp1jq-keepassxc-2.3.4/share/man/
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/mlz2zx601y6q92mg2qm75gf0ia2fp1jq-keepassxc-2.3.4/lib  /nix/store/mlz2zx601y6q92mg2qm75gf0ia2fp1jq-keepassxc-2.3.4/bin
patching script interpreter paths in /nix/store/mlz2zx601y6q92mg2qm75gf0ia2fp1jq-keepassxc-2.3.4
checking for references to /build in /nix/store/mlz2zx601y6q92mg2qm75gf0ia2fp1jq-keepassxc-2.3.4...
postPatchMkspecs
postPatchMkspecs
```
