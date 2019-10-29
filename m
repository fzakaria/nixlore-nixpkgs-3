From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.koji: 1.13.0 -> 1.14.3, addressing CVE-2019-17109
Date: Tue, 29 Oct 2019 21:20:24 +0000
Message-ID: <72202.rc340331530@nixpkgs.nixlore.dev>
In-Reply-To: <72202.rc339861492@nixpkgs.nixlore.dev>
References: <72202@nixpkgs.nixlore.dev> <72202.rc339861492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72202#discussion_r340331530
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/koji/default.nix b/pkgs/development/python-modules/koji/default.nix
> @@ -2,12 +2,12 @@
>  
>  buildPythonPackage rec {
>    pname = "koji";
> -  version = "1.13.0";
> +  version = "1.14.3";
>    format = "other";

Agh.
