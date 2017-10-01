From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kore: init at 2.0.0
Date: Sun, 01 Oct 2017 17:48:14 +0000
Message-ID: <29989.rc142035945@nixpkgs.nixlore.dev>
In-Reply-To: <29989.rc142035752@nixpkgs.nixlore.dev>
References: <29989@nixpkgs.nixlore.dev> <29989.rc142035752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29989#discussion_r142035945
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/kore/default.nix b/pkgs/development/web/kore/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  name = "kore-2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jorisvink";
> +    repo = "kore";
> +    rev = "a16348d5241b0b82f09c51cf3161872b6916cd76";

Actually the upstream tagname itself *is* "2.0.0-release", so it's just referring to a git tag, not any GitHub format or anything.
