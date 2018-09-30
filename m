From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [18.09] flatpak: 0.99.3 -> 1.0.2 (cherry-picked from master)
Date: Sun, 30 Sep 2018 14:33:00 +0000
Message-ID: <47515.c425724924@nixpkgs.nixlore.dev>
In-Reply-To: <47515@nixpkgs.nixlore.dev>
References: <47515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47515#issuecomment-425724924
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, I just run `nix-build nixos/release.nix -A tests.flatpak.x86_64-linux` and `nix-build nixos/release.nix -A tests.xdg-desktop-portal.x86_64-linux`.
