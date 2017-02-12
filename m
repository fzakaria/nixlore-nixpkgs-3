From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfg-repo-cleaner: init at 1.12.15
Date: Sun, 12 Feb 2017 06:32:25 +0000
Message-ID: <22694.rc100684528@nixpkgs.nixlore.dev>
In-Reply-To: <22694.patch.f6dd263d4244@nixpkgs.nixlore.dev>
References: <22694@nixpkgs.nixlore.dev> <22694.patch.f6dd263d4244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22694#discussion_r100684528
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/bfg-repo-cleaner/default.nix b/pkgs/applications/version-management/git-and-tools/bfg-repo-cleaner/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +        that the BFG can't - but the BFG is much better for the tasks above, because
> +        it's faster (10-720x), simpler (dedicated to just removing things), and
> +        beautiful (can use Scala instead of bash to script customizations).
> +      '';
> +      license = licenses.gpl3;
> +      maintainers = [ maintainers.changlinli ];
> +      platforms = platforms.unix;
> +      downloadPage = "https://mvnrepository.com/artifact/com.madgag/bfg/1.12.15";

You probably ought to substitute in the version number from the variable defined up above here - or perhaps just omit the versioned part of the url and link to the page listing all versions?
