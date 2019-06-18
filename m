From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Tue, 18 Jun 2019 22:52:55 +0000
Message-ID: <61114.rc295061012@nixpkgs.nixlore.dev>
In-Reply-To: <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r295061012
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/ruby.section.md b/doc/languages-frameworks/ruby.section.md
> @@ -0,0 +1,380 @@
> [...]
> +
> +In some cases, especially if the gem has native extensions, you might need to
> +modify the way the gem is built.
> +
> +This is done via a common configuration file that includes all of the
> +workarounds for each gem.
> +
> +This file lives at `/pkgs/development/ruby-modules/gem-config/default.nix`,

```suggestion
This file lives at `pkgs/development/ruby-modules/gem-config/default.nix`,
```
