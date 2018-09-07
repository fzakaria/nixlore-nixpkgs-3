From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.61.0 -> 7.61.1
Date: Fri, 07 Sep 2018 11:23:32 +0000
Message-ID: <46295.c419410060@nixpkgs.nixlore.dev>
In-Reply-To: <46295@nixpkgs.nixlore.dev>
References: <46295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46295#issuecomment-419410060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46295&attempt_id=7b6d3a1c-7cda-42f8-bccf-9d0a6eec4668)

Attempted: curl

Partial log (click to expand)
```
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/iafbbm56hz5xsk2x9vah3hljfakx7vh2-curl-7.61.1/lib
patching script interpreter paths in /nix/store/iafbbm56hz5xsk2x9vah3hljfakx7vh2-curl-7.61.1
gzipping man pages under /nix/store/8agy0z9wc7xcfmdbraz4kshp2a62skpd-curl-7.61.1-man/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8agy0z9wc7xcfmdbraz4kshp2a62skpd-curl-7.61.1-man
gzipping man pages under /nix/store/n538rlf98zc1ihzqll13gimiysic14s4-curl-7.61.1-devdoc/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/n538rlf98zc1ihzqll13gimiysic14s4-curl-7.61.1-devdoc
/nix/store/5vz7f03gv7z6gsyc5mp72fysmjyf06sq-curl-7.61.1-bin
```
