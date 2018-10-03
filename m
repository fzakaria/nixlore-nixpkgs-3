From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.2.4 -> 2.3.0
Date: Wed, 03 Oct 2018 08:28:27 +0000
Message-ID: <47715.c426553434@nixpkgs.nixlore.dev>
In-Reply-To: <47715@nixpkgs.nixlore.dev>
References: <47715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47715#issuecomment-426553434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47715&attempt_id=746d7013-891c-4df3-8fb0-8ae4d12aa3fd)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/rvbbxis69npgwf8anz5qga6wwcsgmqvw-urh-2.3.0/lib/python3.6/site-packages/urh/dev/native/lib/hackrf.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/rvbbxis69npgwf8anz5qga6wwcsgmqvw-urh-2.3.0/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rvbbxis69npgwf8anz5qga6wwcsgmqvw-urh-2.3.0/lib  /nix/store/rvbbxis69npgwf8anz5qga6wwcsgmqvw-urh-2.3.0/bin
patching script interpreter paths in /nix/store/rvbbxis69npgwf8anz5qga6wwcsgmqvw-urh-2.3.0
checking for references to /build in /nix/store/rvbbxis69npgwf8anz5qga6wwcsgmqvw-urh-2.3.0...
wrapping `/nix/store/rvbbxis69npgwf8anz5qga6wwcsgmqvw-urh-2.3.0/bin/urh_cli'...
wrapping `/nix/store/rvbbxis69npgwf8anz5qga6wwcsgmqvw-urh-2.3.0/bin/urh'...
postPatchMkspecs
/nix/store/rvbbxis69npgwf8anz5qga6wwcsgmqvw-urh-2.3.0
```
