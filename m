From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: add option to enable calendar
Date: Wed, 12 Apr 2017 18:03:50 +0000
Message-ID: <24851.rc111220224@nixpkgs.nixlore.dev>
In-Reply-To: <24851.rc111218264@nixpkgs.nixlore.dev>
References: <24851@nixpkgs.nixlore.dev> <24851.rc111218264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24851#discussion_r111220224
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -7,7 +7,7 @@
>  , autoconf213, which, m4
>  , writeScript, xidel, common-updater-scripts, coreutils, gnused, gnugrep, curl
>  , enableGTK3 ? false, gtk3, wrapGAppsHook
> -, debugBuild ? false
> +, debugBuild ? false, config

Okay, sure. Should I do a fixup commit, rebase -i, and force push? Or just add more commits?
