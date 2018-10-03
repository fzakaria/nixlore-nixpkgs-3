From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.2.2 -> 2.3.0
Date: Wed, 03 Oct 2018 23:02:42 +0000
Message-ID: <47827.c426831824@nixpkgs.nixlore.dev>
In-Reply-To: <47827@nixpkgs.nixlore.dev>
References: <47827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47827#issuecomment-426831824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47827&attempt_id=eb936c31-b639-4754-bc3a-7a5d4149f577)

Attempted: audacity

Partial log (click to expand)
```
checking how to run the C++ preprocessor... g++ -E
checking for C++ compiler vendor... gnu
checking for lrint... yes
checking for lrintf... yes
gnu XXX
checking whether C++ compiler accepts -msse... no
configure: error: Need a version of gcc with -msse
configure: error: ./configure failed for lib-src/sbsms
builder for '/nix/store/4kvsiripcigvygkk2p2az9hs54b9qnbl-audacity-2.3.0.drv' failed with exit code 1
error: build of '/nix/store/4kvsiripcigvygkk2p2az9hs54b9qnbl-audacity-2.3.0.drv' failed
```
