From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework-robocop: init at 9.5.1
Date: Thu, 17 Dec 2026 16:07:30 +0000
Message-ID: <600903.rc4965081640@nixpkgs.nixlore.dev>
In-Reply-To: <600903.patch.876aa63aede5@nixpkgs.nixlore.dev>
References: <600903@nixpkgs.nixlore.dev> <600903.patch.876aa63aede5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600903#discussion_r4965081640
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217160730.z89Zy6WEH4-unc3So1HTfvFwcGV6pVvedgw8UGSYdWY@z>

> diff --git a/pkgs/by-name/ro/robotframework-robocop/package.nix b/pkgs/by-name/ro/robotframework-robocop/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    mcp = [
> +      fastmcp
> +      pydantic
> +    ];
> +  };
> +
> +  postInstall = ''
> +    rm $out/bin/robocop-mcp

Maybe a comment here (why this is removed)?
