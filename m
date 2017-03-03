From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build can't build Haskell executables that depend on postgresql-libpq
Date: Fri, 03 Mar 2017 20:55:21 +0000
Message-ID: <23454.c284067655@nixpkgs.nixlore.dev>
In-Reply-To: <23454@nixpkgs.nixlore.dev>
References: <23454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23454#issuecomment-284067655
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how it's possible that the `nix-build` of your project ends up linking against the host system's `libssl.so`. That should not be happening, no? Can I find your setup somewhere so that I can try to reproduce this phenomenon?
