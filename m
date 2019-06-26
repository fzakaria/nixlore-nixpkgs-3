From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-user-docs: Add meta attributes
Date: Wed, 26 Jun 2019 21:34:21 +0000
Message-ID: <63825.rc297876303@nixpkgs.nixlore.dev>
In-Reply-To: <63825.patch.da4aac76cfb7@nixpkgs.nixlore.dev>
References: <63825@nixpkgs.nixlore.dev> <63825.patch.da4aac76cfb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63825#discussion_r297876303
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/gnome-user-docs/default.nix b/pkgs/data/documentation/gnome-user-docs/default.nix
> @@ -17,4 +17,11 @@ stdenv.mkDerivation rec {
> [...]
>      };
>    };
> +
> +  meta = {
> +    homepage = "https://gitlab.gnome.org/GNOME/gnome-user-docs";
> +    description = "GNOME User Documentation";
> +    license = stdenv.lib.licenses.cc-by-30;
> +    maintainers = [];

```suggestion
    maintainers = gnome3.maintainers;
```
