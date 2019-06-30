From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-you-should-use: init at 1.1.0
Date: Sun, 30 Jun 2019 01:02:05 +0000
Message-ID: <63920.rc298814916@nixpkgs.nixlore.dev>
In-Reply-To: <63920.rc298811484@nixpkgs.nixlore.dev>
References: <63920@nixpkgs.nixlore.dev> <63920.rc298811484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63920#discussion_r298814916
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-you-should-use/default.nix b/pkgs/shells/zsh/zsh-you-should-use/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MichaelAquilina";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0fig5ralagi5jajk7gdm52jvwql17qk9cd6j98qsndvckb26a753";
> +  };
> +
> +  dontBuild = true;

(on a side-note: `dontBuild` isn't used to disable tests).

But do you think it is? It doesn't seem too widely adopted :)
