From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osmium-tool: init at 1.9.1 incl. dependencies
Date: Fri, 02 Nov 2018 10:59:05 +0000
Message-ID: <49429.c435343132@nixpkgs.nixlore.dev>
In-Reply-To: <49429@nixpkgs.nixlore.dev>
References: <49429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49429#issuecomment-435343132
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49429&attempt_id=1ea7844e-1fbb-458a-afeb-700e4e904f45)

Attempted: protozero, libosmium, osmium-tool

Partial log (click to expand)
```
cannot build derivation '/nix/store/mm16vbvkc7p2bii1rm0rwpsmll0400ha-curl-7.61.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9wr601lhid1vgvy33pv0b3mqh2i91400-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/493vz7r40rn5zi81a991s1hsr9m9cwds-python-2.7.15.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/847hns24vlf6qv5kny3l9ji2fm1b5p94-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pscldmsn7c0vzn6jb57rbrs9c13h1y3l-libarchive-3.3.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/gnikfh749v0rr9qmrp6m387aficnvkns-cmake-3.12.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/mca7q8v0gzrmgg4kblj73j6qhr0m507q-protozero-1.6.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/m1dpf7m4hjndszxlka0fq77p7iw8898d-libosmium-2.14.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/zb39fl7ikca81b4h4l8zigg0gzsbz952-osmium-tool-1.9.1.drv': 7 dependencies couldn't be built
error: build of '/nix/store/m1dpf7m4hjndszxlka0fq77p7iw8898d-libosmium-2.14.2.drv', '/nix/store/mca7q8v0gzrmgg4kblj73j6qhr0m507q-protozero-1.6.3.drv', '/nix/store/zb39fl7ikca81b4h4l8zigg0gzsbz952-osmium-tool-1.9.1.drv' failed
```
