From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lean4: bundle external kernels
Date: Fri, 27 Nov 2026 14:48:17 +0000
Message-ID: <591796.rc4720766759@nixpkgs.nixlore.dev>
In-Reply-To: <591796.patch.be1a87619d99@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev> <591796.patch.be1a87619d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796#discussion_r4720766759
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127144817.4jsCl2dQZyuMFg1xhSQzXV7ttFtn_XmYZxyw30ZBLrY@z>

> diff --git a/pkgs/by-name/na/nanoda-lib/package.nix b/pkgs/by-name/na/nanoda-lib/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0-unstable-2026-11-07";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ammkrn";
> +    repo = "nanoda_lib";
> +    rev = "0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929";

```suggestion
    rev = "4c544ed4099c8227f07d5de77ad1e69fb0740a27";
```
