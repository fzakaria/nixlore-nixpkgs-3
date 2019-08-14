From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: Don't run as root
Date: Wed, 14 Aug 2019 06:48:29 +0000
Message-ID: <66338.rc313725708@nixpkgs.nixlore.dev>
In-Reply-To: <66338.rc312234062@nixpkgs.nixlore.dev>
References: <66338@nixpkgs.nixlore.dev> <66338.rc312234062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66338#discussion_r313725708
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-kde.nix
> @@ -30,15 +30,27 @@ with lib;
>        Version=1.0
>        Type=Application
>        Name=NixOS Manual
> -      Exec=firefox ${config.system.build.manual.manualHTMLIndex}

So this can be removed?
