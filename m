From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] watchexec: darwin support
Date: Sun, 09 Sep 2018 21:27:25 +0000
Message-ID: <46313.c419746190@nixpkgs.nixlore.dev>
In-Reply-To: <46313@nixpkgs.nixlore.dev>
References: <46313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46313#issuecomment-419746190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46313&attempt_id=ffb01ae4-8cfd-4a15-a1ac-756c35b25b2c)

Attempted: watchexec

Partial log (click to expand)
```
running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4r2mxg1f43c78b06q7xs7k66wjh9kvp8-watchexec-1.9.0/bin
patching script interpreter paths in /nix/store/4r2mxg1f43c78b06q7xs7k66wjh9kvp8-watchexec-1.9.0
/nix/store/4r2mxg1f43c78b06q7xs7k66wjh9kvp8-watchexec-1.9.0
```
