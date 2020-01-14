From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ignite: init at 0.2.1
Date: Tue, 14 Jan 2020 19:05:33 +0000
Message-ID: <77685.rc366518768@nixpkgs.nixlore.dev>
In-Reply-To: <77685.patch.1c613434c5c0@nixpkgs.nixlore.dev>
References: <77685@nixpkgs.nixlore.dev> <77685.patch.1c613434c5c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77685#discussion_r366518768
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynvml/default.nix b/pkgs/development/python-modules/pynvml/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, pythonOlder
> +, pytest
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pynvml";
> +  version = "8.0.4";
> +

```suggestion
```
