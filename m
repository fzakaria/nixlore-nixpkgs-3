From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.mbox-importer: fix hydra build
Date: Tue, 17 Apr 2018 10:14:44 +0000
Message-ID: <39018.rc182022298@nixpkgs.nixlore.dev>
In-Reply-To: <39018.patch.223aad2053ad@nixpkgs.nixlore.dev>
References: <39018@nixpkgs.nixlore.dev> <39018.patch.223aad2053ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39018#discussion_r182022298
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/mbox-importer.nix b/pkgs/applications/kde/mbox-importer.nix
> @@ -15,6 +15,7 @@ mkDerivation {
>      akonadi akonadi-search kconfig kservice kio mailcommon mailimporter messagelib
>    ];
>    preHook = ''

@xeji I must have left this in here by accident. Could you just remove the `preHook` entirely?
