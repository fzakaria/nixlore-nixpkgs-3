From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clonehero: init at 0.23.2.2
Date: Wed, 25 Nov 2020 16:17:21 +0000
Message-ID: <67643.rc530493171@nixpkgs.nixlore.dev>
In-Reply-To: <67643.patch.61b94d70722d@nixpkgs.nixlore.dev>
References: <67643@nixpkgs.nixlore.dev> <67643.patch.61b94d70722d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67643#discussion_r530493171
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/clonehero/fhs-wrapper.nix b/pkgs/games/clonehero/fhs-wrapper.nix
> @@ -0,0 +1,39 @@
> +{ clonehero-unwrapped
> +, clonehero-xdg-wrapper

This doesn't exist anymore, so this package doesn't build.
