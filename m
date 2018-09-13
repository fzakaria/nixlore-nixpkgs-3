From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: enable all features
Date: Thu, 13 Sep 2018 10:57:26 +0000
Message-ID: <46600.c420967655@nixpkgs.nixlore.dev>
In-Reply-To: <46600@nixpkgs.nixlore.dev>
References: <46600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46600#issuecomment-420967655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46600&attempt_id=7abafe16-5c39-49ca-9a10-0daf48d44e4a)

Attempted: wolfssl

Partial log (click to expand)
```
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v49d5757gllbrvrfzklpdhnmw8paz5d1-wolfssl-3.15.3-dev/lib  /nix/store/v49d5757gllbrvrfzklpdhnmw8paz5d1-wolfssl-3.15.3-dev/bin
patching script interpreter paths in /nix/store/v49d5757gllbrvrfzklpdhnmw8paz5d1-wolfssl-3.15.3-dev
/nix/store/v49d5757gllbrvrfzklpdhnmw8paz5d1-wolfssl-3.15.3-dev/bin/wolfssl-config: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/113424priln6g5dimi4zz7yks9jrslpw-wolfssl-3.15.3-doc
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qfc40l7w9g6a4fyc7jsjy3701y6pfpk9-wolfssl-3.15.3-lib/lib
patching script interpreter paths in /nix/store/qfc40l7w9g6a4fyc7jsjy3701y6pfpk9-wolfssl-3.15.3-lib
/nix/store/kmj390y7q1mqa2476hx9qz1viyzlahks-wolfssl-3.15.3
```
