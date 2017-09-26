From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.16.6 -> 2.18.0
Date: Tue, 26 Sep 2017 09:12:26 +0000
Message-ID: <29796.rc140999381@nixpkgs.nixlore.dev>
In-Reply-To: <29796.patch.cbfeb4d8f6d3@nixpkgs.nixlore.dev>
References: <29796@nixpkgs.nixlore.dev> <29796.patch.cbfeb4d8f6d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29796#discussion_r140999381
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10805,20 +10805,20 @@ with pkgs;
> [...]
>    webkitgtk24x-gtk3 = callPackage ../development/libraries/webkitgtk/2.4.nix {
>      harfbuzz = harfbuzz-icu;
>      gst-plugins-base = gst_all_1.gst-plugins-base;
>      inherit (darwin) libobjc;
>    };
>  
> -  webkitgtk216x = callPackage ../development/libraries/webkitgtk/2.16.nix {
> +  webkitgtk217x = callPackage ../development/libraries/webkitgtk/2.17.nix {

2.17 is unstable version of 2.18. As such, it can be removed.
