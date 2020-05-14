From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 14 May 2020 12:39:44 +0000
Message-ID: <76653.rc425103618@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r425103618
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-categories/default.nix b/pkgs/development/libraries/agda/agda-categories/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    license = licenses.bsd3;
> +    platforms = platforms.unix;
> +    # agda categories takes a lot of memory to build.
> +    # This can be removed if this is eventually fixed upstream.
> +    hydraPlatforms = [];
> +    # Waiting for release 0.2 for this to work
> +    broken = true;
> +    maintainers = with maintainers; [ alexarice ];

You can add me as a maintainer if you want
