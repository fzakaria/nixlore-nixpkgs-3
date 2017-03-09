From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrax: 1.8.2 -> 1.9.8
Date: Thu, 09 Mar 2017 09:25:00 +0000
Message-ID: <23649.rc105118754@nixpkgs.nixlore.dev>
In-Reply-To: <23649.rc105058360@nixpkgs.nixlore.dev>
References: <23649@nixpkgs.nixlore.dev> <23649.rc105058360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23649#discussion_r105118754
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21557,18 +21557,23 @@ in {
>    rackspace-novaclient = callPackage ../development/python-modules/rackspace-novaclient.nix { };
>  
>    pyrax = buildPythonPackage rec {

done
