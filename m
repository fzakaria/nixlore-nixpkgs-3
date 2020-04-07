From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Tue, 07 Apr 2020 04:13:32 +0000
Message-ID: <78772.rc404524388@nixpkgs.nixlore.dev>
In-Reply-To: <78772.patch.c3c0f4708379@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.patch.c3c0f4708379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r404524388
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibmquantumexperience/default.nix b/pkgs/development/python-modules/ibmquantumexperience/default.nix
> @@ -1,33 +0,0 @@
> [...]
> -, buildPythonPackage
> -, fetchPypi
> -, requests
> -, requests_ntlm
> -}:
> -
> -buildPythonPackage rec {
> -  pname = "IBMQuantumExperience";

please remove associated entry in pkgs/top-level/python-modules.nix

```
getting status of '/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/packet-spot-eval-1/pkgs/development/python-modules/ibmquantumexperience': No such file or directory
```
