From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 2+ weeks
Date: Thu, 14 Apr 2016 16:08:35 +0000
Message-ID: <14595.c210022604@nixpkgs.nixlore.dev>
In-Reply-To: <14595@nixpkgs.nixlore.dev>
References: <14595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14595#issuecomment-210022604
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With workaround in bf5e339d246714b59ee6ac14d9a76eb39ff1241b, `nix-build '<nixos/release.nix>' -A ova.x86_64-linux` succeeds
See https://github.com/NixOS/patchelf/issues/93
