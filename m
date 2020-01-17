From: "antoinerg" <antoinerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dash: init at 1.8.0
Date: Fri, 17 Jan 2020 20:42:55 +0000
Message-ID: <77837.rc368128082@nixpkgs.nixlore.dev>
In-Reply-To: <77837.rc368114271@nixpkgs.nixlore.dev>
References: <77837@nixpkgs.nixlore.dev> <77837.rc368114271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77837#discussion_r368128082
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  # No tests in archive
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Dash is a Python framework for building analytical web applications. No JavaScript required.";
> +    homepage = https://dash.plot.ly/;
> +    license = with lib.licenses; [ mit ];

Done in https://github.com/NixOS/nixpkgs/commit/411a351773bb6b47beb51f1530f5510aea376dbd
