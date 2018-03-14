From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.8 -> 2.4.9
Date: Wed, 14 Mar 2018 19:24:33 +0000
Message-ID: <37009.c373145124@nixpkgs.nixlore.dev>
In-Reply-To: <37009@nixpkgs.nixlore.dev>
References: <37009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37009#issuecomment-373145124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37009&attempt_id=e95ecf34-c8b8-423b-9747-869c7f9b9709)

Attempted: igv

Partial log (click to expand)
```
'igv.sh' -> '/nix/store/q5c9jyg6gc4v3ns7rw5lxj7v4v916a7f-igv-2.4.9/share/igv.sh'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q5c9jyg6gc4v3ns7rw5lxj7v4v916a7f-igv-2.4.9
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q5c9jyg6gc4v3ns7rw5lxj7v4v916a7f-igv-2.4.9/bin 
patching script interpreter paths in /nix/store/q5c9jyg6gc4v3ns7rw5lxj7v4v916a7f-igv-2.4.9
/nix/store/q5c9jyg6gc4v3ns7rw5lxj7v4v916a7f-igv-2.4.9/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/q5c9jyg6gc4v3ns7rw5lxj7v4v916a7f-igv-2.4.9/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-igv-2.4.9.drv-0 in /nix/store/q5c9jyg6gc4v3ns7rw5lxj7v4v916a7f-igv-2.4.9...
/nix/store/q5c9jyg6gc4v3ns7rw5lxj7v4v916a7f-igv-2.4.9
```
