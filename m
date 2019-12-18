From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Wed, 18 Dec 2019 11:44:27 +0000
Message-ID: <75522.rc359299940@nixpkgs.nixlore.dev>
In-Reply-To: <75522.rc357989584@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.rc357989584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r359299940
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -1,42 +1,78 @@
> [...]
> +, autoPatchelfHook
> +, wrapQtAppsHook
> +, libbsd
> +, python27
> +, gmpxx
> +, ncurses5
> +, gnustep
> +,

done
