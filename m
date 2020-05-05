From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netris: init at 0.52
Date: Tue, 05 May 2020 16:43:13 +0000
Message-ID: <85382.rc420252227@nixpkgs.nixlore.dev>
In-Reply-To: <85382.rc419395908@nixpkgs.nixlore.dev>
References: <85382@nixpkgs.nixlore.dev> <85382.rc419395908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85382#discussion_r420252227
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/netris/default.nix b/pkgs/games/netris/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "0gmxbpn50pnffidwjchkzph9rh2jm4wfq7hj8msp5vhdq5h0z9hm";
> +  };
> +
> +  buildInputs = [
> +    ncurses
> +  ];
> +
> +  configurePhase = ''

got it, thanks! :-)
