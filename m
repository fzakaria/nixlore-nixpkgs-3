From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Tue, 22 Dec 2026 14:20:56 +0000
Message-ID: <504588.rc5018568273@nixpkgs.nixlore.dev>
In-Reply-To: <504588.patch.c929ad77b83c@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev> <504588.patch.c929ad77b83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#discussion_r5018568273
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  # kasane crate tests require a running kakoune process
> +  cargoTestFlags = [
> +    "-p"
> +    "kasane-core"
> +    "-p"
> +    "kasane-tui"
> +  ];

What does this comment mean? Would the tests currently work or not?
