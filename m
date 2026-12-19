From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Sat, 19 Dec 2026 06:36:17 +0000
Message-ID: <554077.rc4986629936@nixpkgs.nixlore.dev>
In-Reply-To: <554077.patch.a070be435a47@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev> <554077.patch.a070be435a47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#discussion_r4986629936
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  vendorHash = "sha256-XZIz+lE2/2RlZ9L3ekjJb35RhXfxXyqezKvGuk74tMQ=";
> +
> +  subPackages = [
> +    "."
> +  ];
> +
> +  __structuredAttrs = true;

I'm currently not sure if `strictDeps = true;` is the standard for `buildGoModule` please look it up.
