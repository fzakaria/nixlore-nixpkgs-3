From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: radeon icd and libvulkan_radeon not in the drivers derivation
Date: Thu, 15 Feb 2018 19:14:38 +0000
Message-ID: <35010.c366031439@nixpkgs.nixlore.dev>
In-Reply-To: <35010@nixpkgs.nixlore.dev>
References: <35010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35010#issuecomment-366031439
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `enableRadv` set to `false` somewhere implicitly in `nixpkgs`?

That would depend on at what commit your nixpkgs repo currently is.
- [At `master` it currently is set to `true` by default](https://github.com/NixOS/nixpkgs/blob/64a4a69929815d13c44de40dcdda006caf1e1464/pkgs/development/libraries/mesa/default.nix#L7).
- [At `release-17.09` it currently is set to `false` by default](https://github.com/NixOS/nixpkgs/blob/b2e7bb5ee80303ec6d0671085f5da424014a601f/pkgs/development/libraries/mesa/default.nix#L7).
