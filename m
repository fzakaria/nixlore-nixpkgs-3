From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wownero: init at 0.4.0.0
Date: Sun, 11 Nov 2018 00:40:11 +0000
Message-ID: <49138.rc232470699@nixpkgs.nixlore.dev>
In-Reply-To: <49138.patch.931ebbc77a45@nixpkgs.nixlore.dev>
References: <49138@nixpkgs.nixlore.dev> <49138.patch.931ebbc77a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49138#discussion_r232470699
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/wownero.nix b/pkgs/applications/altcoins/wownero.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +      Wownero’s emission is capped and supply is finite.
> +
> +      Wownero is a fairly launched coin with no premine.
> +
> +      It’s not a fork of another blockchain. With its own genesis block there is no degradation of privacy caused by ring signatures using different participants for the same transaction outputs.
> +
> +      Unlike opposing forks.

Can you fix the formatting here? Only needs newlines to keep the length under 80 columns, no other newlines needed.
