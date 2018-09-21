From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jackline: 2017-12-24 -> 2018-05-11
Date: Fri, 21 Sep 2018 17:36:22 +0000
Message-ID: <47141.c423615660@nixpkgs.nixlore.dev>
In-Reply-To: <47141@nixpkgs.nixlore.dev>
References: <47141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47141#issuecomment-423615660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47141&attempt_id=edc95a04-1945-40a4-a10a-f5bf286ba013)

Attempted: jackline

Partial log (click to expand)
```
ocamlfind: [WARNING] Package `threads': Linking problems may arise because of the missing -thread or -vmthread switch
# Parallel statistics: { count(total): 6(49), max: 3, min: 2, average(total): 2.667(1.204) }
installing
Processing file jackline.install as jackline.
post-installation fixup
moving /nix/store/bi7bm0mpbqi216kgy4j8v8rl26w9p6ks-jackline-2018-05-11/doc to /nix/store/bi7bm0mpbqi216kgy4j8v8rl26w9p6ks-jackline-2018-05-11/share/doc
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bi7bm0mpbqi216kgy4j8v8rl26w9p6ks-jackline-2018-05-11/lib  /nix/store/bi7bm0mpbqi216kgy4j8v8rl26w9p6ks-jackline-2018-05-11/bin
patching script interpreter paths in /nix/store/bi7bm0mpbqi216kgy4j8v8rl26w9p6ks-jackline-2018-05-11
/nix/store/bi7bm0mpbqi216kgy4j8v8rl26w9p6ks-jackline-2018-05-11
```
