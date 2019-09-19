From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 11:44:49 +0000
Message-ID: <69088.rc326129243@nixpkgs.nixlore.dev>
In-Reply-To: <69088.patch.bcecdd5822c3@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.patch.bcecdd5822c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326129243
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21148,6 +21148,8 @@ in
>  
>    wayv = callPackage ../tools/X11/wayv {};
>  
> +  webmacs = callPackage ../applications/networking/browsers/webmacs {};

I expect you will need `libsForQt5.callPackage` here
