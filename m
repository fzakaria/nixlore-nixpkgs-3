From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xmessage: 1.0.4 -> 1.0.5
Date: Wed, 21 Mar 2018 16:50:15 +0000
Message-ID: <37582.c375014177@nixpkgs.nixlore.dev>
In-Reply-To: <37582@nixpkgs.nixlore.dev>
References: <37582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37582#issuecomment-375014177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37582&attempt_id=942fd45e-f0cc-49c3-9f72-1cf4287dad93)

Attempted: xorg.xmessage

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 app-defaults/Xmessage app-defaults/Xmessage-color '/nix/store/iyksviam3bfvbk0x1727r2w6m2mf7pvj-xmessage-1.0.5/share/X11/app-defaults'
make[2]: Leaving directory '/private/tmp/nix-build-xmessage-1.0.5.drv-0/xmessage-1.0.5'
make[1]: Leaving directory '/private/tmp/nix-build-xmessage-1.0.5.drv-0/xmessage-1.0.5'
propagating requisites
post-installation fixup
gzipping man pages under /nix/store/iyksviam3bfvbk0x1727r2w6m2mf7pvj-xmessage-1.0.5/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iyksviam3bfvbk0x1727r2w6m2mf7pvj-xmessage-1.0.5/bin
patching script interpreter paths in /nix/store/iyksviam3bfvbk0x1727r2w6m2mf7pvj-xmessage-1.0.5
/nix/store/iyksviam3bfvbk0x1727r2w6m2mf7pvj-xmessage-1.0.5
```
