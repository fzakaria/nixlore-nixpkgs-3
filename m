From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musivault: init at 1.16.2; nixos/musivault: init module
Date: Wed, 16 Dec 2026 22:37:39 +0000
Message-ID: <523085.rc4954305779@nixpkgs.nixlore.dev>
In-Reply-To: <523085.patch.4196a7edbe83@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev> <523085.patch.4196a7edbe83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085#discussion_r4954305779
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216223739.hLgv1CRonDdrQ8YsxCjFRupfuv5pn2fFbT7huo_jQbk@z>

> diff --git a/pkgs/by-name/mu/musivault/package.nix b/pkgs/by-name/mu/musivault/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    tests = {
> +      inherit (nixosTests) musivault;
> +    };
> +  };
> +
> +  meta = {
> +    description = "Web application to catalog and explore your vinyl and CD collection";
> +    homepage = "https://github.com/Jeanball/Musivault";

```suggestion
    homepage = "https://musivault.dev/";
```
