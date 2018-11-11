From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs idris docs: Update and improve
Date: Sun, 11 Nov 2018 10:17:32 +0000
Message-ID: <50182.rc232481960@nixpkgs.nixlore.dev>
In-Reply-To: <50182.patch.f8a1333c8e2a@nixpkgs.nixlore.dev>
References: <50182@nixpkgs.nixlore.dev> <50182.patch.f8a1333c8e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50182#discussion_r232481960
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/idris.section.md b/doc/languages-frameworks/idris.section.md
> @@ -1,39 +1,113 @@
> [...]
> +, lib
> +}:
> +build-idris-package  {
> +  name = "yaml";
> +  version = "2018-01-25";
> +
> +  # This is the .ipkg file that should be built, defaults to the package name
> +  # In this case it should build `Yaml.ipkg` instead of `yaml.ipkg`

It's unclear whether this capitalization is specific to the idris infrastructure or the package itself.
