From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloaty: 2018-06-15 -> 1.0
Date: Wed, 08 Aug 2018 12:01:33 +0000
Message-ID: <44716.c411381314@nixpkgs.nixlore.dev>
In-Reply-To: <44716@nixpkgs.nixlore.dev>
References: <44716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44716#issuecomment-411381314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44716&attempt_id=238b7db7-bfd8-4ca7-bbec-17446c5a29d8)

Attempted: bloaty

Partial log (click to expand)
```
cp: error writing 'source/third_party/re2/util/sparse_array.h': No space left on device
cp: error writing 'source/third_party/re2/util/sparse_set.h': No space left on device
cp: error writing 'source/third_party/re2/util/strutil.cc': No space left on device
cp: error writing 'source/third_party/re2/util/strutil.h': No space left on device
cp: error writing 'source/third_party/re2/util/test.cc': No space left on device
cp: error writing 'source/third_party/re2/util/test.h': No space left on device
cp: error writing 'source/third_party/re2/util/utf.h': No space left on device
cp: error writing 'source/third_party/re2/util/util.h': No space left on device
do not know how to unpack source archive /nix/store/f9163kl4lc5f28ifljpiis4g10gyrgjb-source
error: unexpected end-of-file
```
