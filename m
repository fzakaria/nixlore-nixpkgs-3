From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] github-desktop: add GitHub Desktop to NixOS
Date: Tue, 08 Jan 2019 12:57:01 +0000
Message-ID: <53637.rc245985689@nixpkgs.nixlore.dev>
In-Reply-To: <53637.rc245953381@nixpkgs.nixlore.dev>
References: <53637@nixpkgs.nixlore.dev> <53637.rc245953381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53637#discussion_r245985689
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +    mv $out/usr/share $out/share
> +    mv $out/opt/GitHub\ Desktop $out/libexec
> +    rmdir $out/usr $out/opt
> +
> +    chmod -R g-w $out
> +
> +    # patch the binaries

Not yet, thankyou for the recommendation.
