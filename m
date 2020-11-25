From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clonehero: init at 0.23.2.2
Date: Wed, 25 Nov 2020 18:34:58 +0000
Message-ID: <67643.rc530574087@nixpkgs.nixlore.dev>
In-Reply-To: <67643.rc530493171@nixpkgs.nixlore.dev>
References: <67643@nixpkgs.nixlore.dev> <67643.rc530493171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67643#discussion_r530574087
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/clonehero/fhs-wrapper.nix b/pkgs/games/clonehero/fhs-wrapper.nix
> @@ -0,0 +1,39 @@
> +{ clonehero-unwrapped
> +, clonehero-xdg-wrapper

Oh thank you! Sorry about that. I just submitted a fix and everything is working like it was before I removed `clonehero-xdg-wrapper` from `all-packages.nix`
