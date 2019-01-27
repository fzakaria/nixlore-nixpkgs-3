From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Git-Town Package
Date: Sun, 27 Jan 2019 21:42:39 +0000
Message-ID: <54732.rc251256613@nixpkgs.nixlore.dev>
In-Reply-To: <54732.patch.f80a30b6d047@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev> <54732.patch.f80a30b6d047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732#discussion_r251256613
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +    builder = ./install.bash;
> +    src = fetchurl {
> +      url = https://github.com/Originate/git-town/archive/v7.2.0.tar.gz;
> +      sha256 = sha_hash;
> +    };
> +    go = go;
> +    version = version;
> +  }

meta is missing
