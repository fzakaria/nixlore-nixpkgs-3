From: "suree33" <suree33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gh-pr-todo: init at 0.4.0
Date: Sun, 29 Mar 2026 08:47:20 +0000
Message-ID: <504436.rc3005904971@nixpkgs.nixlore.dev>
In-Reply-To: <504436.rc3005799218@nixpkgs.nixlore.dev>
References: <504436@nixpkgs.nixlore.dev> <504436.rc3005799218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504436#discussion_r3005904971
X-GitHub-Login: suree33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260329084720.eO5W86qMG9IKMetApnOQDly73J4jcP-VXQsIbsMV0g0@z>

> diff --git a/pkgs/by-name/gh/gh-pr-todo/package.nix b/pkgs/by-name/gh/gh-pr-todo/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "gh-pr-todo";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Suree33";
> +    repo = "gh-pr-todo";
> +    rev = "v${finalAttrs.version}";

Fixed it. Thank you.
