From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: qt5.qtwebengine: Fix darwin build
Date: Tue, 08 May 2018 07:40:10 +0000
Message-ID: <40149.rc186641179@nixpkgs.nixlore.dev>
In-Reply-To: <40149.patch.76e57dd032bc@nixpkgs.nixlore.dev>
References: <40149@nixpkgs.nixlore.dev> <40149.patch.76e57dd032bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40149#discussion_r186641179
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -24,8 +25,9 @@ qtModule {
>    name = "qtwebengine";
>    qtInputs = [ qtdeclarative qtquickcontrols qtlocation qtwebchannel ];
>    nativeBuildInputs = [
> -    bison coreutils flex git gperf ninja pkgconfig python2 which gn
> +    bison coreutils flex git gperf ninja pkgconfig python2 which gn xcbuild

Is it also required on Linux?
