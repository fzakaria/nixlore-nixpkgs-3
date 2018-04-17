From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.mbox-importer: fix hydra build
Date: Tue, 17 Apr 2018 10:37:26 +0000
Message-ID: <39018.rc182027513@nixpkgs.nixlore.dev>
In-Reply-To: <39018.rc182022298@nixpkgs.nixlore.dev>
References: <39018@nixpkgs.nixlore.dev> <39018.rc182022298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39018#discussion_r182027513
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/mbox-importer.nix b/pkgs/applications/kde/mbox-importer.nix
> @@ -15,6 +15,7 @@ mkDerivation {
>      akonadi akonadi-search kconfig kservice kio mailcommon mailimporter messagelib
>    ];
>    preHook = ''

done
