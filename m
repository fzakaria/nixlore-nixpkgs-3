From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lightgbm
Date: Thu, 23 Nov 2017 08:13:02 +0000
Message-ID: <31954.rc152738421@nixpkgs.nixlore.dev>
In-Reply-To: <31954.patch.2cf95bb88b55@nixpkgs.nixlore.dev>
References: <31954@nixpkgs.nixlore.dev> <31954.patch.2cf95bb88b55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31954#discussion_r152738421
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "1f1drk3s9sfhscp3dvsxhrnn2ajhfrn65rz4gwl09lasy2b8s6wh";
> +  };
> +
> +  propagatedBuildInputs = [ numpy scipy scikitlearn ];
> +  buildInputs = [
> +    cmake
> +  ];
> +

```
Ran 0 tests in 0.000s
```
No tests are found. Either the test runner cannot find tests and needs to be patched, or there simply are no tests in which case the tests need to be disabled. Do include a comment explaining why the tests are disabled.
