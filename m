From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdv: init at 1.6.3
Date: Wed, 21 Mar 2018 09:06:48 +0000
Message-ID: <37495.rc176015298@nixpkgs.nixlore.dev>
In-Reply-To: <37495.patch.b4010ba76b58@nixpkgs.nixlore.dev>
References: <37495@nixpkgs.nixlore.dev> <37495.patch.b4010ba76b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37495#discussion_r176015298
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -20204,6 +20204,26 @@ EOF
> [...]
> +
> +    propagatedBuildInputs = with self; [ markdown pygments pyyaml docopt ];
> +
> +    meta = {
> +      homepage = https://github.com/axiros/terminal_markdown_viewer;
> +      description = "Terminal Markdown Viewer";
> +      license = licenses.bsd;
> +      maintainers = with maintainers; [ synthetica ];

You need to add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix.
