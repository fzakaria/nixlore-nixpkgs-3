From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hangups 0.4.5
Date: Tue, 07 Aug 2018 22:14:28 +0000
Message-ID: <44425.c411220464@nixpkgs.nixlore.dev>
In-Reply-To: <44425@nixpkgs.nixlore.dev>
References: <44425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44425#issuecomment-411220464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44425&attempt_id=eba3186e-7546-418b-b567-a24c459e6fd0)

Attempted: python2.pkgs.readlike, hangups

Partial log (click to expand)
```
/build/hangups-0.4.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z7a04vhgyhhn7maqxlj07l1p4ns4aq0y-hangups-0.4.5
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z7a04vhgyhhn7maqxlj07l1p4ns4aq0y-hangups-0.4.5/lib  /nix/store/z7a04vhgyhhn7maqxlj07l1p4ns4aq0y-hangups-0.4.5/bin
patching script interpreter paths in /nix/store/z7a04vhgyhhn7maqxlj07l1p4ns4aq0y-hangups-0.4.5
checking for references to /build in /nix/store/z7a04vhgyhhn7maqxlj07l1p4ns4aq0y-hangups-0.4.5...
wrapping `/nix/store/z7a04vhgyhhn7maqxlj07l1p4ns4aq0y-hangups-0.4.5/bin/hangups'...
/nix/store/r5z8aykmq7zld4rw2h62xwrlmv7xkja8-python2.7-readlike-0.1.2
/nix/store/z7a04vhgyhhn7maqxlj07l1p4ns4aq0y-hangups-0.4.5
```
