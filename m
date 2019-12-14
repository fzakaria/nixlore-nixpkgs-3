From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-history: Add tests
Date: Sat, 14 Dec 2019 09:59:54 +0000
Message-ID: <75625.rc357908536@nixpkgs.nixlore.dev>
In-Reply-To: <75625.rc357867747@nixpkgs.nixlore.dev>
References: <75625@nixpkgs.nixlore.dev> <75625.rc357867747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75625#discussion_r357908536
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-history/default.nix b/pkgs/shells/zsh/zsh-history/default.nix
> @@ -29,4 +29,8 @@ buildGoModule rec {
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ kampka ];
>    };
> +
> +  passthru.tests = {
> +    installed-tests = nixosTests.zsh-history;

Done
