From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Remove pkg/obj directory from the build outputs.
Date: Tue, 25 Sep 2018 08:17:17 +0000
Message-ID: <47260.c424249229@nixpkgs.nixlore.dev>
In-Reply-To: <47260@nixpkgs.nixlore.dev>
References: <47260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47260#issuecomment-424249229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47260&attempt_id=23b2fb96-9a14-4bdf-8f13-5ef59a0658be)

Attempted: docker

Partial log (click to expand)
```
copying path '/nix/store/v7v9r8zkyyx2q4rxdyb659flx63qg1n6-go-bootstrap' from 'https://cache.nixos.org'...
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
/nix/store/cz8xwi6lmz86lbhj7a1nzlhz2n8j6i9f-stdenv-darwin/setup: fork: Resource temporarily unavailable
mkdir: cannot create directory '': No such file or directory
builder for '/nix/store/dbzl8lvjkxjgjgc5irg8fp73if560k1p-clang.drv' failed with exit code 1
cannot build derivation '/nix/store/yhag5fp7cdy2x6zn1gimwbkzilhkkpvk-go-1.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5yqgm1p4q9kj986vczy58il507csr72z-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9r8ajx4g50sffbih0l23dvkm7df4n3pj-go-md2man-1.0.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ydswjk63gs0hrcw71hzvpzf3fp5aah2v-docker-18.06.1-ce.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ydswjk63gs0hrcw71hzvpzf3fp5aah2v-docker-18.06.1-ce.drv' failed
```
