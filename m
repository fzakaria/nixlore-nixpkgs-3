From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Tue, 28 Apr 2020 19:01:46 +0000
Message-ID: <85899.rc416851996@nixpkgs.nixlore.dev>
In-Reply-To: <85899.rc416851779@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.rc416851779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r416851996
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libevdev/default.nix b/pkgs/development/python-modules/libevdev/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "libevdev";
> +  version = "0.7";

```
builder for '/nix/store/23m9h837hz47560jn43n2pgv2zgswlap-python2.7-libevdev-0.7.drv' failed with exit code 1; last 10 log lines:
  adding 'libevdev-0.7.dist-info/top_level.txt'
  adding 'libevdev-0.7.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/libevdev-0.7/dist /build/libevdev-0.7
  DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. A future version of pip will drop support for Python 2.7. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./libevdev-0.7-py2-none-any.whl
  ERROR: Package 'libevdev' requires a different Python: 2.7.18 not in '>=3'
```
