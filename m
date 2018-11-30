From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] accounts-sso updates
Date: Fri, 30 Nov 2018 19:25:04 +0000
Message-ID: <51263.c443311889@nixpkgs.nixlore.dev>
In-Reply-To: <51263@nixpkgs.nixlore.dev>
References: <51263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51263#issuecomment-443311889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51263&attempt_id=b9e3b0dd-bb33-4112-8653-b71eb2dd176d)

Attempted: gsignondPlugins.mail

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sdkgsw12izz9h2ybv75f3azw7ccf2gh6-gsignond-plugin-mail-0.3.0
shrinking /nix/store/sdkgsw12izz9h2ybv75f3azw7ccf2gh6-gsignond-plugin-mail-0.3.0/lib/gsignond/gplugins/libmail.so
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sdkgsw12izz9h2ybv75f3azw7ccf2gh6-gsignond-plugin-mail-0.3.0/lib
patching script interpreter paths in /nix/store/sdkgsw12izz9h2ybv75f3azw7ccf2gh6-gsignond-plugin-mail-0.3.0
checking for references to /build/ in /nix/store/sdkgsw12izz9h2ybv75f3azw7ccf2gh6-gsignond-plugin-mail-0.3.0...
/nix/store/sdkgsw12izz9h2ybv75f3azw7ccf2gh6-gsignond-plugin-mail-0.3.0
```
