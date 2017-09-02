From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.live-server : init at 1.2.0
Date: Sat, 02 Sep 2017 06:58:57 +0000
Message-ID: <28813.rc136690806@nixpkgs.nixlore.dev>
In-Reply-To: <28813.rc136606681@nixpkgs.nixlore.dev>
References: <28813@nixpkgs.nixlore.dev> <28813.rc136606681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28813#discussion_r136690806
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
> @@ -73,7 +73,7 @@ let
>        version = "3.0.4";
>        src = fetchurl {
>          url = "https://registry.npmjs.org/minimatch/-/minimatch-3.0.4.tgz";
> -        sha512 = "1879a3j85h92ypvb7lpv1dqpcxl49rqnbgs5la18zmj1yqhwl60c2m74254wbr5pp3znckqpkg9dvjyrz6hfz8b9vag5a3j910db4f8";
> +        sha1 = "5166e286457f03306064be5497e8dbb0c3d32083";

Thank you. I didn't have path to this repo in my $NIX_PATH, that is the reason why `generate.sh` use `node2nix` version 1.2.0
