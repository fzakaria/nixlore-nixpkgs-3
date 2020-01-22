From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.doxypypy: init at 0.8.8.6
Date: Wed, 22 Jan 2020 08:10:49 +0000
Message-ID: <78251.rc369416186@nixpkgs.nixlore.dev>
In-Reply-To: <78251.patch.81fef9b0f193@nixpkgs.nixlore.dev>
References: <78251@nixpkgs.nixlore.dev> <78251.patch.81fef9b0f193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78251#discussion_r369416186
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doxypypy/default.nix b/pkgs/development/python-modules/doxypypy/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "627571455c537eb91d6998d95b32efc3c53562b2dbadafcb17e49593e0dae01b";
> +  };
> +    
> +  meta = with lib; {
> +    description = "A Doxygen filter for Python";

```suggestion
    description = "Doxygen filter for Python";
```
