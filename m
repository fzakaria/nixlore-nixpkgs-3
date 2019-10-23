From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] boomerang: 0.4.X -> 0.5.1, various fixes and cleanups
Date: Wed, 23 Oct 2019 20:38:08 +0000
Message-ID: <71833.rc338266146@nixpkgs.nixlore.dev>
In-Reply-To: <71833.patch.472832f19c1b@nixpkgs.nixlore.dev>
References: <71833@nixpkgs.nixlore.dev> <71833.patch.472832f19c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71833#discussion_r338266146
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/boomerang/default.nix b/pkgs/development/tools/boomerang/default.nix
> @@ -1,41 +1,23 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "ceeac";
> -    repo = "boomerang";
> -    rev = "377ff2d7db93d892c925e2d3e61aef818371ce7d";
> -    sha256 = "1ljbyj3b8xckr1wihyii3h576zgq0q88vli0ylpr3p4jxy5sm57j";
> +    owner = "BoomerangDecompiler";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
