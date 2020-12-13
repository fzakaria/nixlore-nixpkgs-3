From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Sun, 13 Dec 2020 22:27:44 +0000
Message-ID: <56985.rc542020093@nixpkgs.nixlore.dev>
In-Reply-To: <56985.rc263141385@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.rc263141385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r542020093
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +      srcDirs ? [],
> +      # Explicit list of files that should be taken in.
> +      srcFiles ? [],
> +      # Exclude dotfiles/dirs by default (unless they are matched explicitly)?
> +      excludeHidden ? true,
> +      # If any of the path components given here appears anywhere in the path,
> +      # (e.g. X in `.../X/...`), the path is excluded (unless matched explicitly).
> +      # Example: `pathComponentExcludes = ["gen", "build"]`.

Done.
