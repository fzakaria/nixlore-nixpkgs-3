From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode-browse: init at 0.4.0
Date: Tue, 10 Nov 2026 18:37:18 +0000
Message-ID: <585097.rc4528962474@nixpkgs.nixlore.dev>
In-Reply-To: <585097.patch.082e84b632cc@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev> <585097.patch.082e84b632cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097#discussion_r4528962474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110183718.0P1KwajszmHa7MO9Nt4FkpHaYTAXq1k6O9Hs1s03bC0@z>

> diff --git a/pkgs/by-name/op/opencode-browse/package.nix b/pkgs/by-name/op/opencode-browse/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  pixelmatch = fetchurl {
> +    url = "https://registry.npmjs.org/pixelmatch/-/pixelmatch-7.2.0.tgz";
> +    hash = "sha512-xhcb4yHu9sM/G7foGzoLtXYcC0zHEaOXXjRKhGup0fw78Nf2Tkiapv4EQyMzrbcmQPsllAI7DbFY2UT7PlI9Pg==";
> +  };
> +  pngjs = fetchurl {
> +    url = "https://registry.npmjs.org/pngjs/-/pngjs-7.0.0.tgz";
> +    hash = "sha512-LKWqWJRhstyYo9pGvgor/ivk2w94eSjE3RGVuzLGlr3NmD8bf7RcYGze1mNdEHRP6TRP6rMuDHk5t44hnTRyow==";
> +  };

Please use the standard buildNpmPackage infrastructure
