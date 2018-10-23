From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: 4.6.2 -> 4.6.3
Date: Tue, 23 Oct 2018 15:38:16 +0000
Message-ID: <48890.c432299334@nixpkgs.nixlore.dev>
In-Reply-To: <48890@nixpkgs.nixlore.dev>
References: <48890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48890#issuecomment-432299334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48890&attempt_id=a40b4323-4c7e-43cd-b30f-80e057897e02)

Attempted: sleuthkit

Partial log (click to expand)
```
gzipping man pages under /nix/store/9kpbmhxgakhxafsxrgqr9phkvp63fi2q-sleuthkit-4.6.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9kpbmhxgakhxafsxrgqr9phkvp63fi2q-sleuthkit-4.6.3/lib  /nix/store/9kpbmhxgakhxafsxrgqr9phkvp63fi2q-sleuthkit-4.6.3/bin
patching script interpreter paths in /nix/store/9kpbmhxgakhxafsxrgqr9phkvp63fi2q-sleuthkit-4.6.3
basename: invalid option -- 'w'
Try 'basename --help' for more information.
basename: invalid option -- 'w'
Try 'basename --help' for more information.
checking for references to /build in /nix/store/9kpbmhxgakhxafsxrgqr9phkvp63fi2q-sleuthkit-4.6.3...
/nix/store/9kpbmhxgakhxafsxrgqr9phkvp63fi2q-sleuthkit-4.6.3
```
