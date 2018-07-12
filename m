From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-rotate-key: init at 1.0.0
Date: Thu, 12 Jul 2018 07:45:23 +0000
Message-ID: <43384.rc201937929@nixpkgs.nixlore.dev>
In-Reply-To: <43384.patch.7741be72e73c@nixpkgs.nixlore.dev>
References: <43384@nixpkgs.nixlore.dev> <43384.patch.7741be72e73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43384#discussion_r201937929
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-rotate-key/default.nix b/pkgs/tools/admin/aws-rotate-key/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "Fullscreen";
> +    repo = "aws-rotate-key";
> +    sha256 = "13q7rns65cj8b4i0s75dbswijpra9z74b462zribwfjdm29by5k1";
> +  };
> +
> +    goDeps = ./deps.nix;

Indentation typo
