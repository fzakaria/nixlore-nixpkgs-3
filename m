From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libraw: 0.18.7 -> 0.18.11 [18.03]
Date: Sat, 12 May 2018 13:45:26 +0000
Message-ID: <40402.c388556298@nixpkgs.nixlore.dev>
In-Reply-To: <40402@nixpkgs.nixlore.dev>
References: <40402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40402#issuecomment-388556298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40402&attempt_id=bf68c589-454b-4fc1-af19-0da3507638e1)

Attempted: libraw

The following builds were skipped because they don't evaluate on x86_64-darwin: krita, shotwell, gthumb, nomacs

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/jg4ac68wimqzkxh0agha5b1b7h7kkz1i-libraw-0.18.11
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/aalpi3lc7756d90yz4gwr2r8kdl775a6-libraw-0.18.11-lib/lib
patching script interpreter paths in /nix/store/aalpi3lc7756d90yz4gwr2r8kdl775a6-libraw-0.18.11-lib
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bbdxd7l3ikvibnbay8zkzymdb03xi2ij-libraw-0.18.11-dev/lib
patching script interpreter paths in /nix/store/bbdxd7l3ikvibnbay8zkzymdb03xi2ij-libraw-0.18.11-dev
strip is /nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/mybbjf1kpzjf70cz81s3icwj2s9gipn9-libraw-0.18.11-doc
/nix/store/jg4ac68wimqzkxh0agha5b1b7h7kkz1i-libraw-0.18.11
```
