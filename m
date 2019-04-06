From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanficfare: 3.1.1 -> 3.6.0
Date: Sat, 06 Apr 2019 12:42:54 +0000
Message-ID: <52320.rc272794649@nixpkgs.nixlore.dev>
In-Reply-To: <52320.rc272793789@nixpkgs.nixlore.dev>
References: <52320@nixpkgs.nixlore.dev> <52320.rc272793789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52320#discussion_r272794649
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/fanficfare/default.nix b/pkgs/tools/text/fanficfare/default.nix
> @@ -1,19 +1,29 @@
> [...]
> +    sha256 = "1ir3m8wknr8shdbmbpiaw73mdpa7mvidkl6pbs9ca23mgwivxa84";
>    };
> +  # src = fetchFromGitHub {
> +  #   owner = "JimmXinu";
> +  #   repo = pname;
> +  #   rev = "v${version}";
> +  #   sha256 = "08c4dphm9hsm4cvg3pd03vbnmz6a5apl6hvn1w5kqpzbwi33i8j2";
> +  # };

Okay, and why not the `fetchFromGitHub` variant?
