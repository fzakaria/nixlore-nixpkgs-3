From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.keepkey: 4.0.0 -> 4.0.2
Date: Wed, 24 Oct 2018 11:28:12 +0000
Message-ID: <48994.c432618632@nixpkgs.nixlore.dev>
In-Reply-To: <48994@nixpkgs.nixlore.dev>
References: <48994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48994#issuecomment-432618632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48994&attempt_id=96c28d2f-2bcc-4267-a9f5-a58883ccd18b)

Attempted: python36Packages.keepkey

Partial log (click to expand)
```
Successfully installed keepkey-4.0.2
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3qih1v96w7k941l65q3ib8692xc8a6fa-python3.6-keepkey-4.0.2
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3qih1v96w7k941l65q3ib8692xc8a6fa-python3.6-keepkey-4.0.2/lib  /nix/store/3qih1v96w7k941l65q3ib8692xc8a6fa-python3.6-keepkey-4.0.2/bin
patching script interpreter paths in /nix/store/3qih1v96w7k941l65q3ib8692xc8a6fa-python3.6-keepkey-4.0.2
checking for references to /build in /nix/store/3qih1v96w7k941l65q3ib8692xc8a6fa-python3.6-keepkey-4.0.2...
wrapping `/nix/store/3qih1v96w7k941l65q3ib8692xc8a6fa-python3.6-keepkey-4.0.2/bin/keepkeyctl'...
/nix/store/3qih1v96w7k941l65q3ib8692xc8a6fa-python3.6-keepkey-4.0.2
```
