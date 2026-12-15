From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Tue, 15 Dec 2026 14:19:32 +0000
Message-ID: <599530.c7738037269@nixpkgs.nixlore.dev>
In-Reply-To: <599530@nixpkgs.nixlore.dev>
References: <599530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530#issuecomment-7738037269
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is sadly not the final time we pack the tarball, see https://github.com/NixOS/infra/blob/4c650710ea4b47cca710c5a0dc2c1fcf2010b6df/pkgs/nixos-channel-scripts/mirror-nixos-branch.pl#L277-L346

Maybe I should put `tarball-files` in `$out/nix-support` so that the later phases can reuse it?
