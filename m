From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.8 -> 2.4.9
Date: Wed, 14 Mar 2018 19:24:23 +0000
Message-ID: <37009.c373145079@nixpkgs.nixlore.dev>
In-Reply-To: <37009@nixpkgs.nixlore.dev>
References: <37009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37009#issuecomment-373145079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37009&attempt_id=13ead062-6d47-4801-903d-479c56097344)

Attempted: igv

Partial log (click to expand)
```
'igv.command' -> '/nix/store/adzbfdy6bgrj9ndm46avr61j1qybzyw0-igv-2.4.9/share/igv.command'
'igv.jar' -> '/nix/store/adzbfdy6bgrj9ndm46avr61j1qybzyw0-igv-2.4.9/share/igv.jar'
'igv.sh' -> '/nix/store/adzbfdy6bgrj9ndm46avr61j1qybzyw0-igv-2.4.9/share/igv.sh'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/adzbfdy6bgrj9ndm46avr61j1qybzyw0-igv-2.4.9/bin
patching script interpreter paths in /nix/store/adzbfdy6bgrj9ndm46avr61j1qybzyw0-igv-2.4.9
/nix/store/adzbfdy6bgrj9ndm46avr61j1qybzyw0-igv-2.4.9/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/adzbfdy6bgrj9ndm46avr61j1qybzyw0-igv-2.4.9/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/adzbfdy6bgrj9ndm46avr61j1qybzyw0-igv-2.4.9
```
