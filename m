From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librelane: 3.0.17 -> 3.1.1
Date: Thu, 31 Dec 2026 11:53:02 +0000
Message-ID: <609431.rc5108870198@nixpkgs.nixlore.dev>
In-Reply-To: <609431.patch.900295206b52@nixpkgs.nixlore.dev>
References: <609431@nixpkgs.nixlore.dev> <609431.patch.900295206b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609431#discussion_r5108870198
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231115302.jR3Cq9Ngn4TfXu3hsK4EOP6x178NQsLH7dO-Jf6puK8@z>

> diff --git a/pkgs/development/python-modules/minitcl/default.nix b/pkgs/development/python-modules/minitcl/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  pybind11,
> +  pybind11-stubgen,
> +  pytestCheckHook,
> +  setuptools,
> +  tcl-9_1,

```suggestion
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  tcl-9_1,
  
  # build-system
  pybind11,
  pybind11-stubgen,
  setuptools,
  
  # tests
  pytestCheckHook,
```
nit
