From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add missing include path to pkg-config files
Date: Tue, 12 May 2020 06:26:15 +0000
Message-ID: <86317.rc423489366@nixpkgs.nixlore.dev>
In-Reply-To: <86317.rc423376108@nixpkgs.nixlore.dev>
References: <86317@nixpkgs.nixlore.dev> <86317.rc423376108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86317#discussion_r423489366
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -67,6 +67,7 @@ let
>          ./qtbase.patch.d/0010-qtbase-qtpluginpath.patch
>          ./qtbase.patch.d/0011-qtbase-assert.patch
>          ./qtbase.patch.d/0012-fix-header_module.patch
> +        ./qtbase.patch.d/0014-qtbase-pkg-config.patch

Agreed. PR is updated.
