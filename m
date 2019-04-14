From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] patchutils: 0.3.3 -> 0.3.4, keep 0.3.3 for fetchpatch
Date: Sun, 14 Apr 2019 02:50:26 +0000
Message-ID: <59422.rc275138701@nixpkgs.nixlore.dev>
In-Reply-To: <59422.patch.1d883a0fde15@nixpkgs.nixlore.dev>
References: <59422@nixpkgs.nixlore.dev> <59422.patch.1d883a0fde15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59422#discussion_r275138701
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/patchutils/0.3.4.nix b/pkgs/tools/text/patchutils/0.3.4.nix
> @@ -0,0 +1,6 @@
> +{ callPackage, ... } @ args:

This file would usually be called default.nix
