From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add the python package 'us' and update 'jellyfish'
Date: Tue, 02 Jan 2018 17:05:37 +0000
Message-ID: <33334.rc159269076@nixpkgs.nixlore.dev>
In-Reply-To: <33334.rc159267744@nixpkgs.nixlore.dev>
References: <33334@nixpkgs.nixlore.dev> <33334.rc159267744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33334#discussion_r159269076
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9794,20 +9794,19 @@ in {
>    jabberbot = callPackage ../development/python-modules/jabberbot {};
>  
>    jedi = callPackage ../development/python-modules/jedi { };
> -
>    jellyfish = buildPythonPackage rec {

@FRidh it seems that `us` requires `jellyfish-0.5.6`. Please advise.
