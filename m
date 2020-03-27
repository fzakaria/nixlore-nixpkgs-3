From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discourse: init at 2.4.1
Date: Fri, 27 Mar 2020 10:14:15 +0000
Message-ID: <83438.rc399160419@nixpkgs.nixlore.dev>
In-Reply-To: <83438.rc398801748@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev> <83438.rc398801748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438#discussion_r399160419
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -0,0 +1,471 @@
> [...]
> +
> +      environment = dcEnv;
> +
> +      path = with pkgs; [
> +        imagemagick
> +        coreutils # nice
> +        procps # ps
> +        git # pointless

Removed
