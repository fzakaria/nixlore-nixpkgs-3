From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.solixble: init at 3.9.0
Date: Wed, 16 Dec 2026 16:54:26 +0000
Message-ID: <602938.rc4949759773@nixpkgs.nixlore.dev>
In-Reply-To: <602938.patch.bdb9992c7773@nixpkgs.nixlore.dev>
References: <602938@nixpkgs.nixlore.dev> <602938.patch.bdb9992c7773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602938#discussion_r4949759773
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216165426.Ymbbi3spx17Y2sWTDeEIF0AW2gEdH4w2FhchssR3U8Y@z>

> diff --git a/pkgs/development/python-modules/solixble/default.nix b/pkgs/development/python-modules/solixble/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-7tgQHYagJi3ECiW/gQzx+ptx7KHdWyHSXOfk5cnaGOs=";
> +  };
> +
> +  pyproject = true;
> +  build-system = [ setuptools ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
instead
