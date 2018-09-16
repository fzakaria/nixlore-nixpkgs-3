From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs-migrator: 6 -> 7
Date: Sun, 16 Sep 2018 16:02:44 +0000
Message-ID: <46747.c421787844@nixpkgs.nixlore.dev>
In-Reply-To: <46747@nixpkgs.nixlore.dev>
References: <46747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46747#issuecomment-421787844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46747&attempt_id=5b8f59cd-4cab-4e65-a6b9-0826c45b0224)

Attempted: ipfs-migrator

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/fr1wks0qh0811pvi3as5a7zg4yvcn0jw-ipfs-migrator-1.4.0-bin/bin
patching script interpreter paths in /nix/store/fr1wks0qh0811pvi3as5a7zg4yvcn0jw-ipfs-migrator-1.4.0-bin
checking for references to /build in /nix/store/fr1wks0qh0811pvi3as5a7zg4yvcn0jw-ipfs-migrator-1.4.0-bin...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/fr1wks0qh0811pvi3as5a7zg4yvcn0jw-ipfs-migrator-1.4.0-bin
```
