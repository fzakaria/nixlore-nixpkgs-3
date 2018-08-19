From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dragon: init at 18.04.3
Date: Sun, 19 Aug 2018 15:30:31 +0000
Message-ID: <45315.rc211106645@nixpkgs.nixlore.dev>
In-Reply-To: <45315.rc211092107@nixpkgs.nixlore.dev>
References: <45315@nixpkgs.nixlore.dev> <45315.rc211092107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45315#discussion_r211106645
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/dragon.nix b/pkgs/applications/kde/dragon.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +
> +mkDerivation {
> +  name = "dragon";
> +  meta = {
> +    license = with lib.licenses; [ gpl2 fdl12 ];
> +    description = "A simple media player for KDE";
> +    maintainers = [ lib.maintainers.ttuegel ];

You're probably right. That was just copypasta. Do I add myself as a maintainer, and add that to this PR?
