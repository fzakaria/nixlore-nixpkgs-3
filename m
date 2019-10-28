From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update pypi2nix
Date: Mon, 28 Oct 2019 20:17:40 +0000
Message-ID: <72052.rc339771350@nixpkgs.nixlore.dev>
In-Reply-To: <72052.patch.b0cb51a6a0f1@nixpkgs.nixlore.dev>
References: <72052@nixpkgs.nixlore.dev> <72052.patch.b0cb51a6a0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72052#discussion_r339771350
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-prefetch-github/default.nix b/pkgs/development/python-modules/nix-prefetch-github/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    attrs
> +    click
> +    effect
> +    jinja2
> +  ];
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
