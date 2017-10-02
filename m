From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leo-editor: 5.5 -> 5.6, add docutils and use pyqt56
Date: Mon, 02 Oct 2017 20:30:35 +0000
Message-ID: <30031.rc142246414@nixpkgs.nixlore.dev>
In-Reply-To: <30031.rc142244543@nixpkgs.nixlore.dev>
References: <30031@nixpkgs.nixlore.dev> <30031.rc142244543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30031#discussion_r142246414
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -257,6 +257,10 @@ in {
>      pythonPackages = self;
>    };
>  
> +  pyqt56 = pkgs.libsForQt56.callPackage ../development/python-modules/pyqt/5.x.nix {

Okay, sure thing.  Sorry about that (pushed new commit with requested change).
