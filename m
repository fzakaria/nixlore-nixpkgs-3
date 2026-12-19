From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: 1.12.0 -> 1.13.0
Date: Sat, 19 Dec 2026 07:39:07 +0000
Message-ID: <604380.rc4986844674@nixpkgs.nixlore.dev>
In-Reply-To: <604380.patch.5a2b1f105729@nixpkgs.nixlore.dev>
References: <604380@nixpkgs.nixlore.dev> <604380.patch.5a2b1f105729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604380#discussion_r4986844674
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219073907.LiwblFf4pCsjiIiKlM9hBLsobx6vQIDFzcadY_8aIpc@z>

> diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix

Oops, running `passthru.updateScirpt` tells me we need to update `passthru.darwinDriverVersion` to 8.0.0.  Could you do that?
