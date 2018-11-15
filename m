From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.0.52 -> 2.1.6-beta1, fixes #46599, fixes #45726
Date: Thu, 15 Nov 2018 14:33:53 +0000
Message-ID: <50379.rc233863850@nixpkgs.nixlore.dev>
In-Reply-To: <50379.rc233863021@nixpkgs.nixlore.dev>
References: <50379@nixpkgs.nixlore.dev> <50379.rc233863021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50379#discussion_r233863850
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -22,14 +26,18 @@
> [...]
> +      qmake = qt5.qmake;
> +      qtbase = qt5.qtbase;
> +      qtsvg = qt5.qtsvg;
> +      qtwebkit = qt5.qtwebkit;
> +      qtwebengine = qt5.qtwebengine;
> +      qtwebsockets = qt5.qtwebsockets;
> +      qtconnectivity = qt5.qtconnectivity;
> +    };

So 5.10 does not work here? I am suprised that one can link an older version of qt against pyqt.
