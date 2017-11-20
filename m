From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kruler: init at 5.0
Date: Mon, 20 Nov 2017 16:23:57 +0000
Message-ID: <31866.rc152039754@nixpkgs.nixlore.dev>
In-Reply-To: <31866.rc152038044@nixpkgs.nixlore.dev>
References: <31866@nixpkgs.nixlore.dev> <31866.rc152038044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31866#discussion_r152039754
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kruler.nix b/pkgs/applications/kde/kruler.nix
> @@ -0,0 +1,17 @@
> [...]
> +  knotifications, kwindowsystem, kxmlgui, qtx11extras
> +}:
> +
> +mkDerivation {
> +  name = "kruler";
> +  meta = {
> +    license = with lib.licenses; [ gpl2 ];
> +    maintainers = [ lib.maintainers.fridh ];

I've changed maintainer to me.
