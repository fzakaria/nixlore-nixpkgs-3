From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctools, darwin-bintuils: Don't always bring in headers
Date: Fri, 17 Nov 2017 20:00:38 +0000
Message-ID: <31754.r77546136@nixpkgs.nixlore.dev>
In-Reply-To: <31754@nixpkgs.nixlore.dev>
References: <31754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31754#pullrequestreview-77546136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
cannot build derivation ‘/nix/store/kji9x5vxhprb9mhv9haak94s0f85wq8r-configd-osx-10.8.5.drv’: 9 dependencies couldn't be built
cannot build derivation ‘/nix/store/ycaqx2iaihwz3k5xq3fqgkmik9ss8h8d-python-2.7.14.drv’: 15 dependencies couldn't be built
cannot build derivation ‘/nix/store/q88hb96wbkpk3fvcjf8mzf121gdll18c-asciidoc-8.6.9.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/pidlykxl6lag9s9b9rcxdlqph1vqxzq7-libxml2-2.9.5.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/d2r12sccmkh3c1fazqkvavrgllw6ij58-libxslt-1.1.29.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/g4i1gjmk24h45m97jnc2fly3q7gp93sa-xmlto-0.0.28.drv’: 9 dependencies couldn't be built
cannot build derivation ‘/nix/store/7yipdwd877g7pj71vxz9faylqix25b91-opensp-1.5.2.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/1rfq9r6k10xg70kajrahrrr93i13i26v-docbook2X-0.8.8.drv’: 15 dependencies couldn't be built
cannot build derivation ‘/nix/store/s6ivycd0gf71i3pxv9c31f1xkp88a3da-git-2.15.0.drv’: 32 dependencies couldn't be built
error: build of ‘/nix/store/s6ivycd0gf71i3pxv9c31f1xkp88a3da-git-2.15.0.drv’ failed
```
