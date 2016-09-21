From: "Jookia" <Jookia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rfc htpdate
Date: Wed, 21 Sep 2016 23:17:56 +0000
Message-ID: <18818.rc79953524@nixpkgs.nixlore.dev>
In-Reply-To: <18818.rc79893415@nixpkgs.nixlore.dev>
References: <18818@nixpkgs.nixlore.dev> <18818.rc79893415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18818#discussion_r79953524
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/htpdate.nix b/nixos/modules/services/networking/htpdate.nix
> @@ -0,0 +1,83 @@
> [...]
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    # Make tools such as htpdate available in the system path
> +    environment.systemPackages = [ htpdate ];

Fixed!
