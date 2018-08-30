From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kythe: init at 0.0.28
Date: Thu, 30 Aug 2018 15:17:18 +0000
Message-ID: <45778.rc214072285@nixpkgs.nixlore.dev>
In-Reply-To: <45778.patch.1177d9f49925@nixpkgs.nixlore.dev>
References: <45778@nixpkgs.nixlore.dev> <45778.patch.1177d9f49925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45778#discussion_r214072285
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kythe/default.nix b/pkgs/development/tools/kythe/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      code. At a high level, the main goal of Kythe is to provide a standard,
> +      language-agnostic interchange mechanism, allowing tools that operate on
> +      source code — including build systems, compilers, interpreters, static
> +      analyses, editors, code-review applications, and more — to share
> +      information with each other smoothly.  '';
> +    homepage = https://kythe.io/;
> +    license = licenses.asl20;
> +    platforms = platforms.linux;

Would you like to add yourself as a maintainer of this package? We prefer all new packages to have a maintainer.
