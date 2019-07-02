From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Tue, 02 Jul 2019 16:36:43 +0000
Message-ID: <64047.rc299577132@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc299567157@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc299567157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299577132
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4660,6 +4660,11 @@ in {
>      inherit (pkgs) pkgconfig;
>    };
>  
> +  wxPython40 = callPackage ../development/python-modules/wxPython/4.0.nix {

correct, nixops for example has nixops_1_6_1 for it's last release that supports azure.
