From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kconfiglib: init at 10.36.0
Date: Thu, 24 Jan 2019 14:23:54 +0000
Message-ID: <54537.rc250624358@nixpkgs.nixlore.dev>
In-Reply-To: <54537.r196052877@nixpkgs.nixlore.dev>
References: <54537@nixpkgs.nixlore.dev> <54537.r196052877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54537#discussion_r250624358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Kconfiglib/default.nix b/pkgs/development/python-modules/Kconfiglib/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    repo = "Kconfiglib";
> +    rev = "v${version}";
> +    sha256 = "0dzdak70ss56n68qssxi9fi9b55y36wj3xiph5y7dw7dbjqax9fi";
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
