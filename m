From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afflib: 3.7.16 -> 3.7.17
Date: Fri, 21 Sep 2018 05:57:08 +0000
Message-ID: <47090.c423422137@nixpkgs.nixlore.dev>
In-Reply-To: <47090@nixpkgs.nixlore.dev>
References: <47090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47090#issuecomment-423422137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47090&attempt_id=12e6cfc3-b7b0-4796-943e-6c9143266b34)

Attempted: sleuthkit

Partial log (click to expand)
```
gzipping man pages under /nix/store/vf2h4jznj04zh48l1blyf0n13k4i5xxf-sleuthkit-4.6.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vf2h4jznj04zh48l1blyf0n13k4i5xxf-sleuthkit-4.6.2/lib  /nix/store/vf2h4jznj04zh48l1blyf0n13k4i5xxf-sleuthkit-4.6.2/bin
patching script interpreter paths in /nix/store/vf2h4jznj04zh48l1blyf0n13k4i5xxf-sleuthkit-4.6.2
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/vf2h4jznj04zh48l1blyf0n13k4i5xxf-sleuthkit-4.6.2...
/nix/store/vf2h4jznj04zh48l1blyf0n13k4i5xxf-sleuthkit-4.6.2
```
