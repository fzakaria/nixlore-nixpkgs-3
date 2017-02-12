From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfg-repo-cleaner: init at 1.12.15
Date: Sun, 12 Feb 2017 06:35:06 +0000
Message-ID: <22694.rc100684549@nixpkgs.nixlore.dev>
In-Reply-To: <22694.rc100684528@nixpkgs.nixlore.dev>
References: <22694@nixpkgs.nixlore.dev> <22694.rc100684528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22694#discussion_r100684549
X-GitHub-Login: changlinli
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

Ah yes; I was being silly and completely forgot to put that in after pulling it out as a variable earlier. One sec while I change that... (assuming that there isn't a preference to just omit the versioned part of the url)
