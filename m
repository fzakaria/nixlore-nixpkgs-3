From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zsh-history: init at unstable-2019-08-29
Date: Wed, 25 Sep 2019 12:07:06 +0000
Message-ID: <67670.rc328082873@nixpkgs.nixlore.dev>
In-Reply-To: <67670.patch.0bfefb091376@nixpkgs.nixlore.dev>
References: <67670@nixpkgs.nixlore.dev> <67670.patch.0bfefb091376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67670#discussion_r328082873
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-history/default.nix b/pkgs/shells/zsh/zsh-history/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = {
> +    description = "A CLI to provide enhanced history for your shell";
> +    license = licenses.mit;
> +    homepage = https://github.com/b4b4r07/history;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ kampka ];
> +    outputsToInstall = [ "out" "bin" ];

Are there other outputs that shouldn't be installed? What is the reason? Again, is it different from other Go packages?
