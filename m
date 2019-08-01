From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.46 -> 75.0.3770.8
Date: Thu, 01 Aug 2019 13:02:24 +0000
Message-ID: <63034.rc309683975@nixpkgs.nixlore.dev>
In-Reply-To: <63034.patch.8981fa0d175c@nixpkgs.nixlore.dev>
References: <63034@nixpkgs.nixlore.dev> <63034.patch.8981fa0d175c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63034#discussion_r309683975
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/selenium/chromedriver/default.nix b/pkgs/development/tools/selenium/chromedriver/default.nix
> @@ -28,7 +28,7 @@ let
>  in
>  stdenv.mkDerivation rec {
>    name = "chromedriver-${version}";
> -  version = "2.46";
> +  version = "75.0.3770.8";

"76.0.3809.68" was released, would you mind updating it?
