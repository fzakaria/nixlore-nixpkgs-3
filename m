From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 14:13:40 +0000
Message-ID: <531657.rc3421433625@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421433625
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616141340.QHRDJiLEnH8tWzBqiAsTR3kFRortmpy_ggLaN0Thoxo@z>

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -520,6 +525,96 @@ Version 3 is the minimum supported value. Versions 1 and 2 were removed in the 2
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "foo";
> +  version = "0-unstable-1980-01-01";
> +
> +  src = {
> +    #...
> +  };
> +

To encourage users to use it
```suggestion
  __structuredAttrs = true;
```
