From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i fails due to "unsupported builtin function 'buildenv'"
Date: Sun, 01 Sep 2019 19:51:12 +0000
Message-ID: <42319.c526947963@nixpkgs.nixlore.dev>
In-Reply-To: <42319@nixpkgs.nixlore.dev>
References: <42319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42319#issuecomment-526947963
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix for me whas to use `sudo nix-env -i` instead of `nix-env -i`.

Got the hint from https://discourse.nixos.org/t/is-nix-channel-update-broken-in-nix-2-1-on-darwin/873/3.
