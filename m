From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genxword: init at 2.0.1
Date: Sun, 10 May 2020 23:20:12 +0000
Message-ID: <87477.rc422715221@nixpkgs.nixlore.dev>
In-Reply-To: <87477.rc422695695@nixpkgs.nixlore.dev>
References: <87477@nixpkgs.nixlore.dev> <87477.rc422695695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87477#discussion_r422715221
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/genxword/default.nix b/pkgs/applications/misc/genxword/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pango
> +    gtksourceview3
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    pycairo
> +    pygobject3
> +  ];

Nice trick! But is it really worth it?
