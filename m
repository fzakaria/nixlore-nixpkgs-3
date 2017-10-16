From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Pipenv, update pew
Date: Mon, 16 Oct 2017 02:38:25 +0000
Message-ID: <30442.rc144745206@nixpkgs.nixlore.dev>
In-Reply-To: <30442.rc144724834@nixpkgs.nixlore.dev>
References: <30442@nixpkgs.nixlore.dev> <30442.rc144724834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30442#discussion_r144745206
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15567,6 +15578,27 @@ in {
> [...]
> +    propagatedBuildInputs = with self; [ pew pip requests flake8 ];
> +
> +    doCheck = false;
> +
> +    meta = {
> +      description = "Python Development Workflow for Humans";
> +      license = licenses.mit;
> +      platforms = platforms.all;

Ok, I added myself as maintainer
