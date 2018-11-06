From: "rdnetto4" <rdnetto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] humanize: remove platform restriction
Date: Tue, 06 Nov 2018 23:30:27 +0000
Message-ID: <49773.rc231333130@nixpkgs.nixlore.dev>
In-Reply-To: <49773.rc230652833@nixpkgs.nixlore.dev>
References: <49773@nixpkgs.nixlore.dev> <49773.rc230652833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49773#discussion_r231333130
X-GitHub-Login: rdnetto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/humanize/default.nix b/pkgs/development/python-modules/humanize/default.nix
> @@ -22,7 +22,6 @@ buildPythonPackage rec {
>      homepage = https://github.com/jmoiron/humanize;
>      license = licenses.mit;
>      maintainers = with maintainers; [ ];
> -    platforms = platforms.linux; # can only test on linux

Good catch, will fix.
