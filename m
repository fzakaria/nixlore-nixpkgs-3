From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudmonkey: init at 5.3.3 with related dependency argcomplete: init at 1.8.2
Date: Fri, 26 May 2017 20:39:08 +0000
Message-ID: <26124.rc118785813@nixpkgs.nixlore.dev>
In-Reply-To: <26124.patch.a61e58b12106@nixpkgs.nixlore.dev>
References: <26124@nixpkgs.nixlore.dev> <26124.patch.a61e58b12106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26124#discussion_r118785813
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1159,6 +1159,28 @@ in {
>      };
>    };
>  
> +  argcomplete = buildPythonPackage rec {

Python modules have to be in the directory `pkgs/development/python-modules/` as suggested [here](http://nixos.org/nixpkgs/manual/#contributing-guidelines).
