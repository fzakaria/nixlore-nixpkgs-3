From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimplugin-unison-syntax: init at 1.0M1c
Date: Sat, 06 Jun 2020 23:20:10 +0000
Message-ID: <67229.rc436308105@nixpkgs.nixlore.dev>
In-Reply-To: <67229.rc435546693@nixpkgs.nixlore.dev>
References: <67229@nixpkgs.nixlore.dev> <67229.rc435546693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67229#discussion_r436308105
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -260,6 +260,18 @@ self: super: {
> [...]
> +    version = "2019-08-21";
> +    src = fetchFromGitHub {
> +      owner = "unisonweb";
> +      repo = "unison";
> +      rev = "08effd4535d2f388d9548ed238755bb38d48175b";
> +      sha256 = "0kbx5h41hsqzmfq6kb2c3p3a59z0xjvwg6ixyv4gs0kwkj7bvdfj";
> +    };
> +    preInstall = "cd editor-support/vim";

Ah thanks, and thanks for the review!  I'll swing back to this shortly and incorporate your suggestions.  Thanks!
