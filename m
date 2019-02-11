From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] spotifyd: init at 0.2.2
Date: Mon, 11 Feb 2019 16:17:13 +0000
Message-ID: <47172.c462389055@nixpkgs.nixlore.dev>
In-Reply-To: <47172@nixpkgs.nixlore.dev>
References: <47172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47172#issuecomment-462389055
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out the `nixos-unstable` branch (at commit `bc41317e24317b0f506287f2d5bab00140b9b50e`). I then manually copied your spotifyd package (https://github.com/NixOS/nixpkgs/pull/47172/commits/714034d8c9cee30c3c713ccec53256fe96196f3f), manually commenting out the `cargoBuildFlags` line. Then `nix-env -iA nixpkgs.spotifyd` worked.
