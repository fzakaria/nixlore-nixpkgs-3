From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mkdocs: Initialise at 0.16.3
Date: Tue, 26 Sep 2017 16:02:15 +0000
Message-ID: <29808.rc141103389@nixpkgs.nixlore.dev>
In-Reply-To: <29808.patch.ca5e22957c67@nixpkgs.nixlore.dev>
References: <29808@nixpkgs.nixlore.dev> <29808.patch.ca5e22957c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29808#discussion_r141103389
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11247,14 +11247,13 @@ in {
>    linode-api = callPackage ../development/python-modules/linode-api { };
>  
>    livereload = buildPythonPackage rec {

could you move this expression to `python-modules/livereload/default.nix`
