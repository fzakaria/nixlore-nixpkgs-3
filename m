From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Pipenv, update pew
Date: Sun, 15 Oct 2017 16:48:08 +0000
Message-ID: <30442.rc144724834@nixpkgs.nixlore.dev>
In-Reply-To: <30442.patch.4192053600d4@nixpkgs.nixlore.dev>
References: <30442@nixpkgs.nixlore.dev> <30442.patch.4192053600d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30442#discussion_r144724834
X-GitHub-Login: Mic92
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

Do you want to maintain this package?
