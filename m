From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] azure-cli: init at 2.0.76
Date: Fri, 15 Nov 2019 17:41:45 +0000
Message-ID: <71797.rc346936426@nixpkgs.nixlore.dev>
In-Reply-To: <71797.rc346727216@nixpkgs.nixlore.dev>
References: <71797@nixpkgs.nixlore.dev> <71797.rc346727216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71797#discussion_r346936426
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-appconfiguration/azure-mgmt-apimanagement/default.nix b/pkgs/development/python-modules/azure-mgmt-appconfiguration/azure-mgmt-apimanagement/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildPythonPackage, fetchPypi

oh yea, it is, messed up a cp command when I was fleshing out the dependencies
