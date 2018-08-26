From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 16:07:29 +0000
Message-ID: <45630.rc212830989@nixpkgs.nixlore.dev>
In-Reply-To: <45630.patch.6d903a940752@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev> <45630.patch.6d903a940752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#discussion_r212830989
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gopher/gopherclient/default.nix b/pkgs/applications/networking/gopher/gopherclient/default.nix
> @@ -40,5 +40,6 @@ buildGoPackage rec {
>      license = licenses.mit;
>      maintainers = with maintainers; [ orivej ];
>      platforms = platforms.linux;
> +    broken = true;

cc @orivej
