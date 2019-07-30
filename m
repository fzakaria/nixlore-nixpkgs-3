From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyTelegramBotAPI: Init at 3.6.6
Date: Tue, 30 Jul 2019 16:21:43 +0000
Message-ID: <65509.rc308817883@nixpkgs.nixlore.dev>
In-Reply-To: <65509.rc308660691@nixpkgs.nixlore.dev>
References: <65509@nixpkgs.nixlore.dev> <65509.rc308660691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65509#discussion_r308817883
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -979,6 +979,8 @@ in {
>  
>    pystache = callPackage ../development/python-modules/pystache { };
>  
> +  pyTelegramBotAPI = callPackage ../development/python-modules/pyTelegramBotAPI { };

Fixed
