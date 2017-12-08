From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build wineWow by default
Date: Fri, 08 Dec 2017 07:57:32 +0000
Message-ID: <32435.c350198219@nixpkgs.nixlore.dev>
In-Reply-To: <32435@nixpkgs.nixlore.dev>
References: <32435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32435#issuecomment-350198219
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default wine is the `wine32` build: https://github.com/NixOS/nixpkgs/blob/f2f524a31c14a516ab84a0819019cdd3a8d7dc07/pkgs/top-level/all-packages.nix#L19798. You may choose `wine64` and `wineWow` instead (but in my limited and possibly obsolete experience `wineWow` does not run as well as `wine32` or at all).
