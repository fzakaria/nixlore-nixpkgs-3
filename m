From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-baseconv: init at 1.2.2
Date: Fri, 27 Mar 2020 19:46:09 +0000
Message-ID: <83275.rc399502140@nixpkgs.nixlore.dev>
In-Reply-To: <83275.patch.380b2ef65e66@nixpkgs.nixlore.dev>
References: <83275@nixpkgs.nixlore.dev> <83275.patch.380b2ef65e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83275#discussion_r399502140
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-baseconv/default.nix b/pkgs/development/python-modules/python-baseconv/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "python-baseconv";
> +  version = "1.2.2";
> +
> +  src = fetchPypi {
> +    inherit pname version ;
> +    sha256 = "0539f8bd0464013b05ad62e0a1673f0ac9086c76b43ebf9f833053527cd9931b";
> +  };
> +

since there's not tests
```suggestion
  pythonImportsCheck = [ "baseconv" ];
  
```
