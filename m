From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add licenses
Date: Fri, 12 Oct 2018 22:31:21 +0000
Message-ID: <48291.c429480345@nixpkgs.nixlore.dev>
In-Reply-To: <48291@nixpkgs.nixlore.dev>
References: <48291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48291#issuecomment-429480345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48291&attempt_id=be204a10-25d1-4100-81e5-cba3ade2ff66)

Attempted: airspy, grantlee, hspell, hunspell, id3lib, qt-gstreamer

The following builds were skipped because they don't evaluate on aarch64-linux: hyena

Partial log (click to expand)
```
     ^
gcc.link.dll bin.v2/libs/graph/build/gcc-7.3.0/release/threading-multi/libboost_graph.so.1.55.0
common.copy stage/lib/libboost_graph.so.1.55.0
ln-UNIX stage/lib/libboost_graph.so
...failed updating 3 targets...
...skipped 6 targets...
...updated 556 targets...
builder for '/nix/store/5vsfj4498kg1v56qxbvd1s7dyw6rg1fb-boost-1.55.0.drv' failed with exit code 1
cannot build derivation '/nix/store/2x6yry8yx7p8wccnirl4wfzbk3rfmjmv-qt-gstreamer-0.10.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2x6yry8yx7p8wccnirl4wfzbk3rfmjmv-qt-gstreamer-0.10.3.drv' failed
```
