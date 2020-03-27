From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 27 Mar 2020 09:26:55 +0000
Message-ID: <82939.rc399133750@nixpkgs.nixlore.dev>
In-Reply-To: <82939.patch.8a236c60a9a2@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.patch.8a236c60a9a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399133750
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/belr/default.nix b/pkgs/development/libraries/belr/default.nix
> @@ -1,24 +1,27 @@
> [...]
> +  version = "unstable-2020-03-09";
>  
> -  src = fetchFromGitHub {
> -    owner = "BelledonneCommunications";
> -    repo = baseName;
> -    rev = version;
> -    sha256 = "0mf8lsyq1z3b5p47c00lnwc8n7v9nzs1fd2g9c9hnz6fjd2ka44w";
> +  src = fetchurl {

use fetchFromGitLab
