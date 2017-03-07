From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libqmlbind: init at 0.2.0
Date: Tue, 07 Mar 2017 22:20:43 +0000
Message-ID: <23547.rc104795569@nixpkgs.nixlore.dev>
In-Reply-To: <23547.rc104625917@nixpkgs.nixlore.dev>
References: <23547@nixpkgs.nixlore.dev> <23547.rc104625917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23547#discussion_r104795569
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqmlbind/default.nix b/pkgs/development/libraries/libqmlbind/default.nix
> @@ -49,6 +48,6 @@ stdenv.mkDerivation rec {
>      homepage = https://github.com/seanchas116/libqmlbind;
>      description = "C bindings for QML, used for binding to other languages";
>      license = with licenses; [ mit fdl13 ];
> -    maintainers = [ "0BobTheJanitor <Changing Email>" ]
> +    maintainers = [ "0BobTheJanitor <Changing Email>" ];

I'm currently getting a new email and domain, but I can add it now and just update it later.
