From: "nthorne" <nthorne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-big-picture: init at 0.9.0
Date: Sun, 09 Jul 2017 19:23:29 +0000
Message-ID: <27206.rc126313142@nixpkgs.nixlore.dev>
In-Reply-To: <27206.rc126150288@nixpkgs.nixlore.dev>
References: <27206@nixpkgs.nixlore.dev> <27206.rc126150288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27206#discussion_r126313142
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix b/pkgs/applications/version-management/git-and-tools/git-big-picture/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +python2Packages.buildPythonApplication rec {
> +    pname = "git-big-picture";
> +    version = "0.9.0";
> +
> +    name = "${pname}-${version}";
> +
> +    src = fetchgit {

Fixed.
