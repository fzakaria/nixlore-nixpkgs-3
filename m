From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certmgr: init at 1.6.1
Date: Fri, 03 Aug 2018 15:24:53 +0000
Message-ID: <44406.rc207581237@nixpkgs.nixlore.dev>
In-Reply-To: <44406.rc207580118@nixpkgs.nixlore.dev>
References: <44406@nixpkgs.nixlore.dev> <44406.rc207580118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44406#discussion_r207581237
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/certmgr/default.nix b/pkgs/tools/security/certmgr/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +buildGoPackage rec {
> +  version = "1.6.1";
> +  name = "certmgr-${version}";
> +
> +  goPackagePath = "github.com/cloudflare/certmgr/";
> +
> +  nativeBuildInputs = [ ];

Of course. Though I already did that. Apparently not.. Removed now :)
