From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Sun, 13 Dec 2020 22:27:41 +0000
Message-ID: <56985.rc542020082@nixpkgs.nixlore.dev>
In-Reply-To: <56985.rc263141189@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.rc263141189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r542020082
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +  explicitSourceFilter =
> +    {
> +      # List of dirs under which all recursively contained files are taken in
> +      # (unless a file is filtered by other arguments).
> +      # Dirs that match explicitly are immediately taken in.
> +      srcDirs ? [],
> +      # Explicit list of files that should be taken in.
> +      srcFiles ? [],

Done.
