From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Introduce environment.profileRelativeSessionVariables
Date: Tue, 17 Sep 2019 12:41:40 +0000
Message-ID: <68492.rc325143296@nixpkgs.nixlore.dev>
In-Reply-To: <68492.rc325134670@nixpkgs.nixlore.dev>
References: <68492@nixpkgs.nixlore.dev> <68492.rc325134670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68492#discussion_r325143296
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -219,8 +219,6 @@ in
>          # Load themes from system environment
>          QT_PLUGIN_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtPluginPrefix;
>          QML2_IMPORT_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtQmlPrefix;

I'm not familiar with these things for QT, so I choose to not change this so the PR doesn't get blocked. Looking at git blame it was intentional a while ago, so I'd have to check with @ttuegel.
