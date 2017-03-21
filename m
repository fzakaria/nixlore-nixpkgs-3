From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: enable darwin compatibility
Date: Tue, 21 Mar 2017 03:24:07 +0000
Message-ID: <24139.rc107065979@nixpkgs.nixlore.dev>
In-Reply-To: <24139.patch.b97dd5f560ce@nixpkgs.nixlore.dev>
References: <24139@nixpkgs.nixlore.dev> <24139.patch.b97dd5f560ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24139#discussion_r107065979
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix
> @@ -266,7 +307,7 @@ stdenv.mkDerivation {
>      description = "A cross-platform application framework for C++";
>      license = with licenses; [ fdl13 gpl2 lgpl21 lgpl3 ];
>      maintainers = with maintainers; [ bbenoist qknight ttuegel ];

Wouldn't you like to ensure being notified of future proposed changes to `qtbase` by listing yourself as a maintainer?
