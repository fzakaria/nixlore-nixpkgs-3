From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Mon, 10 Dec 2018 21:53:20 +0000
Message-ID: <50957.rc240394810@nixpkgs.nixlore.dev>
In-Reply-To: <50957.rc240389855@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev> <50957.rc240389855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#discussion_r240394810
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
> @@ -0,0 +1,41 @@
> +{

My problem with the first approach is that it should then be used everywhere, not just for the function's argument set. So I'll go with the second.
