From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pantable: init at 0.12.2
Date: Fri, 27 Mar 2020 20:54:25 +0000
Message-ID: <55797.rc399532765@nixpkgs.nixlore.dev>
In-Reply-To: <55797.patch.3bf0e65c274f@nixpkgs.nixlore.dev>
References: <55797@nixpkgs.nixlore.dev> <55797.patch.3bf0e65c274f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55797#discussion_r399532765
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/pantable/default.nix b/pkgs/tools/text/pantable/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "1wk3fff87jf3srx0q370ggblng0vxx0lphxhy8m2wypw7ap3q8xw";
> +  };
> +
> +  propagatedBuildInputs = [ panflute backports_csv ];
> +
> +  meta = with lib; {
> +    description = "CSV Tables in Markdown: Pandoc Filter for CSV Tables";
> +    homepage = https://ickc.github.io/pantable/;

```suggestion
    homepage = "https://ickc.github.io/pantable/";
```
