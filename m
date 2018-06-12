From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperfine: 1.0.0 -> 1.1.0
Date: Tue, 12 Jun 2018 09:53:39 +0000
Message-ID: <41867.c396533721@nixpkgs.nixlore.dev>
In-Reply-To: <41867@nixpkgs.nixlore.dev>
References: <41867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41867#issuecomment-396533721
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41867&attempt_id=550cf316-0ed1-4628-9685-f397e0731f69)

Attempted: hyperfine

Partial log (click to expand)
```
test hyperfine::outlier_detection::test_detect_outliers ... ok

test result: ok. 5 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2ip96z03pcqqnfscd18gmnscbzlx305-hyperfine-1.1.0/bin
patching script interpreter paths in /nix/store/h2ip96z03pcqqnfscd18gmnscbzlx305-hyperfine-1.1.0
/nix/store/h2ip96z03pcqqnfscd18gmnscbzlx305-hyperfine-1.1.0
```
