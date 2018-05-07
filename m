From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcm2ps: 8.13.20 -> 8.13.21
Date: Mon, 07 May 2018 13:13:19 +0000
Message-ID: <40121.c387060177@nixpkgs.nixlore.dev>
In-Reply-To: <40121@nixpkgs.nixlore.dev>
References: <40121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40121#issuecomment-387060177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40121&attempt_id=e96b9060-95e0-4219-80da-b7b4e0a47c41)

Attempted: abcm2ps

Partial log (click to expand)
```
for f in ./*.abc ./*.eps ./*.txt; do \
        install -m 644 $f /nix/store/15lxnq3x3hm8cykdvivc0wk6q9ncnr7r-abcm2ps-8.13.21/doc/abcm2ps; \
done
glibPreFixupPhase
post-installation fixup
moving /nix/store/15lxnq3x3hm8cykdvivc0wk6q9ncnr7r-abcm2ps-8.13.21/doc to /nix/store/15lxnq3x3hm8cykdvivc0wk6q9ncnr7r-abcm2ps-8.13.21/share/doc
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/15lxnq3x3hm8cykdvivc0wk6q9ncnr7r-abcm2ps-8.13.21/bin
patching script interpreter paths in /nix/store/15lxnq3x3hm8cykdvivc0wk6q9ncnr7r-abcm2ps-8.13.21
/nix/store/15lxnq3x3hm8cykdvivc0wk6q9ncnr7r-abcm2ps-8.13.21
```
