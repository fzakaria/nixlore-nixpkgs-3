From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add the python package 'us' and update 'jellyfish'
Date: Tue, 02 Jan 2018 18:15:58 +0000
Message-ID: <33334.rc159282423@nixpkgs.nixlore.dev>
In-Reply-To: <33334.rc159267744@nixpkgs.nixlore.dev>
References: <33334@nixpkgs.nixlore.dev> <33334.rc159267744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33334#discussion_r159282423
X-GitHub-Login: FRidh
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

I've just merged staging into master, so master has 0.5.6 in it. You can rebase on master.
