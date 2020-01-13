From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.onnx: init at version 1.6.0
Date: Mon, 13 Jan 2020 21:53:29 +0000
Message-ID: <71211.rc366048607@nixpkgs.nixlore.dev>
In-Reply-To: <71211.patch.74d5c7aa312c@nixpkgs.nixlore.dev>
References: <71211@nixpkgs.nixlore.dev> <71211.patch.74d5c7aa312c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71211#discussion_r366048607
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -0,0 +1,73 @@
> +{ lib
> +, fetchpatch
> +, buildPythonPackage
> +, fetchPypi
> +, pythonOlder

```suggestion
, pythonOlder
, isPy27
```
