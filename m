From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-credential-gcr: init at 1.4.3
Date: Tue, 20 Feb 2018 07:41:33 +0000
Message-ID: <35117.rc169235799@nixpkgs.nixlore.dev>
In-Reply-To: <35117.patch.8faa916ba47a@nixpkgs.nixlore.dev>
References: <35117@nixpkgs.nixlore.dev> <35117.patch.8faa916ba47a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35117#discussion_r169235799
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/docker-credential-gcr/default.nix b/pkgs/tools/admin/docker-credential-gcr/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "GoogleCloudPlatform";
> +    repo = "docker-credential-gcr";
> +    rev = "v${version}";
> +    sha256 = "1xb88xjyyrdmjcgfv7fqdkv1ip3dpzsdif5vm7vkqvn83s5wj5df";
> +  };
> +
> +  goDeps = ./deps.nix;

You could remove it since it is empty
