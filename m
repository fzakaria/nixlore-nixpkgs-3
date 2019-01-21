From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 15:28:55 +0000
Message-ID: <54425.rc249491591@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r194645680@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r194645680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249491591
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/todo.nix b/pkgs/applications/version-management/sr-ht/todo.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchgit {
> +    url = "https://git.sr.ht/~sircmpwn/todo.sr.ht";
> +    rev = version;
> +    sha256 = "197bwhqjg1bkk825420813lqb1ycpn79qja95hpvwwcif396dhn9";
> +  };
> +
> +  patches = [
> +    ./env.patch

Why's this patch needed?
