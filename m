From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:35:09 +0000
Message-ID: <78772.rc372494433@nixpkgs.nixlore.dev>
In-Reply-To: <78772.patch.c3c0f4708379@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.patch.c3c0f4708379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372494433
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibmquantumexperience/default.nix b/pkgs/development/python-modules/ibmquantumexperience/default.nix
> @@ -1,33 +0,0 @@
> [...]
> -, fetchPypi
> -, requests
> -, requests_ntlm
> -}:
> -
> -buildPythonPackage rec {
> -  pname = "IBMQuantumExperience";
> -  version = "2.0.4";

why remove?
