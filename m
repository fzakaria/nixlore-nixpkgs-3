From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs idris docs: Update and improve
Date: Sun, 11 Nov 2018 10:16:43 +0000
Message-ID: <50182.rc232481945@nixpkgs.nixlore.dev>
In-Reply-To: <50182.patch.f8a1333c8e2a@nixpkgs.nixlore.dev>
References: <50182@nixpkgs.nixlore.dev> <50182.patch.f8a1333c8e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50182#discussion_r232481945
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/idris.section.md b/doc/languages-frameworks/idris.section.md
> @@ -1,39 +1,113 @@
> [...]
> +00pruviloj-idx.ibc
> +00base-idx.ibc
> +00contrib-idx.ibc
> +```
> +
> +## Building an Idris project with Nix
> +
> +Creating a Nix expression for an Idris package is rather simple. Here is the derivation for `idrisPackages.yaml` as an example:

Commenting on the simplicity of something that follows seems superfluous, I'm sure the user will decide whether they thing so on their own. :-)
