From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Thu, 18 Feb 2021 23:34:21 +0000
Message-ID: <83434.rc578821541@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc578815064@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc578815064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r578821541
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  nativeBuildInputs = [ autoPatchelfHook maven makeWrapper wrapGAppsHook jdk ];
> +  buildInputs = [ fuse packer jre glib ];
> +
> +  meta = with lib; {
> +    description = "Free client-side encryption for your cloud files";
> +    homepage = "https://cryptomator.org";
> +    license = licenses.gpl3;

gpl3Plus, updated the PR accordingly
