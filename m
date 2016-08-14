From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheKafka: 0.9.0.1 -> 0.10.0.1
Date: Sun, 14 Aug 2016 21:08:56 +0000
Message-ID: <17739.c239697946@nixpkgs.nixlore.dev>
In-Reply-To: <17739@nixpkgs.nixlore.dev>
References: <17739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17739#issuecomment-239697946
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure appears to be unrelated to this change:

```
error: while evaluating ‘callPackageWith’ at /Users/travis/.nox/nixpkgs/lib/customisation.nix:93:35, called from /Users/travis/.nox/nixpkgs/pkgs/top-level/all-packages.nix:14365:17:
while evaluating ‘makeOverridable’ at /Users/travis/.nox/nixpkgs/lib/customisation.nix:54:24, called from /Users/travis/.nox/nixpkgs/lib/customisation.nix:97:8:
undefined variable ‘libtorrentRasterbar_1_09’ at /Users/travis/.nox/nixpkgs/pkgs/top-level/all-packages.nix:14367:27
```

I will try to investigate further tomorrow.
