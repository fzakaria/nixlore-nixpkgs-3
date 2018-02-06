From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow rstudio build
Date: Tue, 06 Feb 2018 07:05:35 +0000
Message-ID: <34606.c363330377@nixpkgs.nixlore.dev>
In-Reply-To: <34606@nixpkgs.nixlore.dev>
References: <34606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34606#issuecomment-363330377
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce. Maybe your system is configured to only use one core? See https://nixos.org/nixos/options.html#nix.buildcores
Or you can pass `--cores 4` to `nix-build` or `nix-shell` to force them build the nix expression with 4 cores.
