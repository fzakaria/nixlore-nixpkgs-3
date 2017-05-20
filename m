From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subliminal: init at 2.0.5
Date: Sat, 20 May 2017 07:23:22 +0000
Message-ID: <25889.rc117604009@nixpkgs.nixlore.dev>
In-Reply-To: <25889.patch.db3e2983a680@nixpkgs.nixlore.dev>
References: <25889@nixpkgs.nixlore.dev> <25889.patch.db3e2983a680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25889#discussion_r117604009
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9367,6 +9367,29 @@ in {
>      };
>    };
>  
> +  subliminal = buildPythonApplication rec {

Please read: https://github.com/nixos-users/wiki/wiki/Python-libraries#contribution-guidelines
regarding adding packages directly `pkgs/top-level/python-packages.nix`.
