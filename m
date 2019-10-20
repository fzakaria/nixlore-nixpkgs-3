From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: setuptools/wheel/pip now bootstrap from source
Date: Sun, 20 Oct 2019 16:19:45 +0000
Message-ID: <71438.rc336785505@nixpkgs.nixlore.dev>
In-Reply-To: <71438.patch.9986d39a9f92@nixpkgs.nixlore.dev>
References: <71438@nixpkgs.nixlore.dev> <71438.patch.9986d39a9f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71438#discussion_r336785505
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wheel/default.nix b/pkgs/development/python-modules/wheel/default.nix
> @@ -15,9 +15,12 @@ buildPythonPackage rec {
>    version = "0.33.6";

should we also bump the version of wheel? This is a rather old version, or is that less important for the bootstrapping process?
