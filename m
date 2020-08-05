From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csxcad: init at 0.6.2
Date: Wed, 05 Aug 2020 23:43:20 +0000
Message-ID: <84644.rc466063808@nixpkgs.nixlore.dev>
In-Reply-To: <84644.patch.7a4b8639e68f@nixpkgs.nixlore.dev>
References: <84644@nixpkgs.nixlore.dev> <84644.patch.7a4b8639e68f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84644#discussion_r466063808
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/csxcad/default.nix b/pkgs/applications/science/electronics/csxcad/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, boost
> +, gmp
> +, mpfr
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "csxcad";
> +  version = "0.6.2";

```suggestion
  version = "unstable-2020-02-08";
```

since the revision points to a commit of that date
