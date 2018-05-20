From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-im: init at 4.0.2
Date: Sun, 20 May 2018 03:44:14 +0000
Message-ID: <40803.c390455467@nixpkgs.nixlore.dev>
In-Reply-To: <40803@nixpkgs.nixlore.dev>
References: <40803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40803#issuecomment-390455467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40803&attempt_id=41f26808-173c-4d21-b1e6-c067db35acf4)

Attempted: libnatpmp, swift-im

Partial log (click to expand)
```
shrinking /nix/store/9yh9dgmlji5sav6ck3cqv8fl8sslfzwl-swift-im-4.0.2/bin/swift-open-uri
shrinking /nix/store/9yh9dgmlji5sav6ck3cqv8fl8sslfzwl-swift-im-4.0.2/bin/swift-im
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9yh9dgmlji5sav6ck3cqv8fl8sslfzwl-swift-im-4.0.2/bin
patching script interpreter paths in /nix/store/9yh9dgmlji5sav6ck3cqv8fl8sslfzwl-swift-im-4.0.2
checking for references to /build in /nix/store/9yh9dgmlji5sav6ck3cqv8fl8sslfzwl-swift-im-4.0.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/fd0q1ddj3p1x8bi2fc6rg6lp1a5g556g-libnatpmp-20150609
/nix/store/9yh9dgmlji5sav6ck3cqv8fl8sslfzwl-swift-im-4.0.2
```
