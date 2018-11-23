From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts-emoji: 2018-04-24-pistol-update -> 2018-08-10-unicode11
Date: Fri, 23 Nov 2018 23:34:54 +0000
Message-ID: <50969.c441329796@nixpkgs.nixlore.dev>
In-Reply-To: <50969@nixpkgs.nixlore.dev>
References: <50969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50969#issuecomment-441329796
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50969&attempt_id=efb3d4fd-9dcf-4f30-979b-c753c26c793b)

Attempted: noto-fonts-emoji

Partial log (click to expand)
```
rm build/emoji/emoji_u1f975.png NotoColorEmoji.tmpl.ttx
glibPreInstallPhase
glibPreInstallPhase
installing
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0icwz6zagb5x3w6spbr297b3rml95qaw-noto-fonts-emoji-2018-08-10-unicode11
/nix/store/0icwz6zagb5x3w6spbr297b3rml95qaw-noto-fonts-emoji-2018-08-10-unicode11
```
