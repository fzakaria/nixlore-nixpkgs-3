From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 16:26:18 +0000
Message-ID: <587965.rc4574625633@nixpkgs.nixlore.dev>
In-Reply-To: <587965.patch.0727a601651e@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.patch.0727a601651e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4574625633
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114162618.Y6tnzGqLet7d73qdfjZLfczMB9ov4vteOCL4J0R94nk@z>

> diff --git a/pkgs/os-specific/linux/binfmt-origin/default.nix b/pkgs/os-specific/linux/binfmt-origin/default.nix

Is this something that needs to live in nixpkgs? In theory, other distros which package nix could offer a `nix-bpf` package (or a `binfmt-origin` package) which sets this up, so it should probably be versioned independently from nixpkgs.
