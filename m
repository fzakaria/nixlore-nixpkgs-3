From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt 5.7 / qt-installer-framework: Init at 2.0.3
Date: Thu, 09 Mar 2017 10:32:18 +0000
Message-ID: <23620.rc105132527@nixpkgs.nixlore.dev>
In-Reply-To: <23620.rc105106436@nixpkgs.nixlore.dev>
References: <23620@nixpkgs.nixlore.dev> <23620.rc105106436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23620#discussion_r105132527
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.7/srcs.nix b/pkgs/development/libraries/qt-5/5.7/srcs.nix
> @@ -122,6 +122,14 @@
>        name = "qtimageformats-opensource-src-5.7.1.tar.xz";
>      };
>    };
> +  qtinstaller = {

It looks like qtinstaller is not part of the Qt library scenarios, but as it is also delivered by upstream and behaves like the other submodules, I would keep it inside the package of qt libraries.
