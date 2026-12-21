From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcanist: 0-unstable-2026-07-19 -> 2026.27, add fgaz to maintainers
Date: Mon, 21 Dec 2026 20:01:20 +0000
Message-ID: <605591.rc5007118565@nixpkgs.nixlore.dev>
In-Reply-To: <605591.patch.8cc7f14f292a@nixpkgs.nixlore.dev>
References: <605591@nixpkgs.nixlore.dev> <605591.patch.8cc7f14f292a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605591#discussion_r5007118565
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221200120.B_qGa9HxX2jY6paDlFuouNzKi276_dVy2Pgvk4Cl4jM@z>

> diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
> @@ -27,17 +26,16 @@ let
> [...]
>    # (archived) phacility/arcanist.
> -  src = fetchFromGitHub {
> -    owner = "phorgeit";
> -    repo = "arcanist";
> -    rev = "b084cd508f587aaa2ed6fef5e2cee163b4bdd259";
> -    hash = "sha256-8QxRCYF4gnuuOBO2lZm9bbfj0ApeqUobPy/MXfhH8zE=";
> +  src = fetchgit {
> +    url = "https://we.phorgee.it/source/arcanist.git";

```suggestion
    url = "https://we.phorge.it/source/arcanist.git";
```
