From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] demoit: init at unstable-2019-03-29
Date: Mon, 08 Apr 2019 19:42:05 +0000
Message-ID: <56234.rc273207867@nixpkgs.nixlore.dev>
In-Reply-To: <56234.patch.5e4ca6a0da6e@nixpkgs.nixlore.dev>
References: <56234@nixpkgs.nixlore.dev> <56234.patch.5e4ca6a0da6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56234#discussion_r273207867
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/demoit/default.nix b/pkgs/servers/demoit/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "demoit";
> +    rev = "391ed33bfb6b459689e0f879dcf071bb4eee1608";
> +    sha256 = "13jk1r4xillcwf4biqr0cyvdvm62kg808pq8fxlqsd47nw3l8pp1";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Live coding demos without Context Switching";
> +    homepage = "https://github.com/dgageot/demoit";

No need to quote this.
