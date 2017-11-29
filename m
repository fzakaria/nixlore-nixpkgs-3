From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build zopfli on macos
Date: Wed, 29 Nov 2017 19:23:50 +0000
Message-ID: <32176.r79967002@nixpkgs.nixlore.dev>
In-Reply-To: <32176@nixpkgs.nixlore.dev>
References: <32176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32176#pullrequestreview-79967002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
these derivations will be built:
  /nix/store/8qbajf2v3kxq5ap6g84vs1qx6b081jfk-zopfli-cmake.patch.drv
  /nix/store/ph01185g4w9aqb99ib4x0kw1x5mh06rg-zopfli-1.0.1.drv
error: a 'x86_64-darwin' is required to build '/nix/store/8qbajf2v3kxq5ap6g84vs1qx6b081jfk-zopfli-cmake.patch.drv', but I am a 'x86_64-linux'
```
