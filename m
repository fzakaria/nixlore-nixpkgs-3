From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 18 Dec 2018 22:36:34 +0000
Message-ID: <44086.rc242731929@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc242614652@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc242614652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r242731929
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,222 @@
> [...]
> +      pdftotext
> +      pillow
> +      pycodestyle
> +      pyocrWithUserTesseract
> +      pytest
> +      pytest-django
> +      pytest-env
> +      # pytest_xdist # Disabled, broken in nixpkgs

It's still broken: https://github.com/NixOS/nixpkgs/issues/45060#issuecomment-448397355
Could you reopen this issue?
