From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rx: init at 1.6.0
Date: Wed, 10 Jan 2018 17:30:03 +0000
Message-ID: <33626.rc160746176@nixpkgs.nixlore.dev>
In-Reply-To: <33626.rc160744198@nixpkgs.nixlore.dev>
References: <33626@nixpkgs.nixlore.dev> <33626.rc160744198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33626#discussion_r160746176
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rxpy/default.nix b/pkgs/development/python-modules/rxpy/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, fetchFromGitHub, buildPythonPackage, nose }:
> +
> +buildPythonPackage rec {
> +  pname = "rxpy";
> +  name = "${pname}-${version}";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {

Yes, Though for future is there some preferred order of sources?
