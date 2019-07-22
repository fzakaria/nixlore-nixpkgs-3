From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brewtarget: init at 2.3.1
Date: Mon, 22 Jul 2019 11:45:12 +0000
Message-ID: <65253.rc305801417@nixpkgs.nixlore.dev>
In-Reply-To: <65253.patch.c76044dab0d2@nixpkgs.nixlore.dev>
References: <65253@nixpkgs.nixlore.dev> <65253.patch.c76044dab0d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65253#discussion_r305801417
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/brewtarget/default.nix b/pkgs/applications/misc/brewtarget/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Brewtarget";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "14xmm6f8xmvypagx4qdw8q9llzmyi9zzfhnzh4kbbflhjbcr7isz";
> +  };
> +
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ];

```suggestion
  nativeBuildInputs = [ cmake ];
```
