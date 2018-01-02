From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add the python package 'us' and update 'jellyfish'
Date: Tue, 02 Jan 2018 16:58:54 +0000
Message-ID: <33334.rc159267744@nixpkgs.nixlore.dev>
In-Reply-To: <33334.patch.a5fdc421ff4e@nixpkgs.nixlore.dev>
References: <33334@nixpkgs.nixlore.dev> <33334.patch.a5fdc421ff4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33334#discussion_r159267744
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

jellyfish upgrade needs to be dropped from this PR because it is currently in the staging branch
