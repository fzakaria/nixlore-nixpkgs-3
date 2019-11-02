From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3packages.stytra: init at 0.8.26
Date: Sat, 02 Nov 2019 02:10:17 +0000
Message-ID: <72353.rc341795246@nixpkgs.nixlore.dev>
In-Reply-To: <72353.patch.f84404385f11@nixpkgs.nixlore.dev>
References: <72353@nixpkgs.nixlore.dev> <72353.patch.f84404385f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72353#discussion_r341795246
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arrayqueues/default.nix b/pkgs/development/python-modules/arrayqueues/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, numpy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "arrayqueues";
> +  version = "1.2.0b0";
> +  disabled = !isPy3k;
> +  format = "wheel";

please don't use wheels, there's a source distribution
```suggestion
```
