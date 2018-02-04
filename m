From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lgi: Fix cairo bindings search path
Date: Sun, 04 Feb 2018 10:25:12 +0000
Message-ID: <34584.c362896457@nixpkgs.nixlore.dev>
In-Reply-To: <34584@nixpkgs.nixlore.dev>
References: <34584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34584#issuecomment-362896457
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well... I'm basically upstream. If you want me to merge that PR immediately, I can do so, but I always hope that pavouk takes a look at my patches.
I updated this PR to use `fetchpatch`. Since the SHA256 sum was not the same as what `wget -O- URL | sha256sum` computed, I just used what `nix-shell` told me to use as the hash. Something about the hash could be added to https://nixos.org/nixpkgs/manual/#sec-patches.
