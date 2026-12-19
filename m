From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Sat, 19 Dec 2026 06:22:32 +0000
Message-ID: <554077.rc4986584363@nixpkgs.nixlore.dev>
In-Reply-To: <554077.patch.bad09fc7c979@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev> <554077.patch.bad09fc7c979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#discussion_r4986584363
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219062232.RK1lv1N_QMaxUq1PuKq6sfpg60JcRT0O16JlhkS8fFk@z>

> diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  buildInputs = [
> +    alsa-lib
> +  ];
> +  nativeBuildInputs = [

```suggestion
  ];
  
  nativeBuildInputs = [
```
some blank lines improve readability.
