From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: setuptools/wheel/pip now bootstrap from source
Date: Sun, 20 Oct 2019 17:16:47 +0000
Message-ID: <71438.rc336787644@nixpkgs.nixlore.dev>
In-Reply-To: <71438.rc336785505@nixpkgs.nixlore.dev>
References: <71438@nixpkgs.nixlore.dev> <71438.rc336785505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71438#discussion_r336787644
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wheel/default.nix b/pkgs/development/python-modules/wheel/default.nix
> @@ -15,9 +15,12 @@ buildPythonPackage rec {
>    version = "0.33.6";

old? 0.33.6 is the latest version
