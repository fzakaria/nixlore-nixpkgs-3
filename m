From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 09 Dec 2019 23:14:07 +0000
Message-ID: <75389.rc355737094@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.8a54abc4a0e8@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.8a54abc4a0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r355737094
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
> @@ -248,6 +248,7 @@ in rec {
>            inherit require;
>            virtualisation.memorySize = 1024;
>            services.xserver.enable = true;
> +          services.xserver.displayManager.slim.enable = false;

Same here.
