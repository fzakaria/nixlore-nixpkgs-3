From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.args: drop
Date: Mon, 14 Dec 2026 09:26:22 +0000
Message-ID: <334535.rc4910701768@nixpkgs.nixlore.dev>
In-Reply-To: <334535.patch.25b31ff0a58e@nixpkgs.nixlore.dev>
References: <334535@nixpkgs.nixlore.dev> <334535.patch.25b31ff0a58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334535#discussion_r4910701768
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214092622.tE2Be2CYLGAe8-awFT8knpR1JiYyOA5m2CaAGxii1bU@z>

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -179,6 +179,7 @@ mapAliases {
>    class-doc = throw "'class-doc' has been removed as its no longer used and no longer updated '"; # Added 2026-11-18
>    class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
>    cmd2_4 = cmd2; # added 2026-11-14
> +  clint = throw "'clint' has been removed as the upstream repository was archived in 2024"; # added 2026-06-31

this probably should be updated
