From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Mon, 12 Feb 2018 18:29:01 +0000
Message-ID: <34167.rc167644978@nixpkgs.nixlore.dev>
In-Reply-To: <34167.rc167644632@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev> <34167.rc167644632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#discussion_r167644978
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +    wrapGAppsHook
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pygtk
> +
> +    defaultIconTheme

Oops. Wrong section.
