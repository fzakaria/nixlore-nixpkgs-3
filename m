From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add the python package 'us' and update 'jellyfish'
Date: Thu, 04 Jan 2018 08:56:30 +0000
Message-ID: <33334.rc159603151@nixpkgs.nixlore.dev>
In-Reply-To: <33334.rc159267744@nixpkgs.nixlore.dev>
References: <33334@nixpkgs.nixlore.dev> <33334.rc159267744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33334#discussion_r159603151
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

Rebased just now
