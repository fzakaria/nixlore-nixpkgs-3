From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rfc3987: init at 1.3.8
Date: Tue, 04 Jun 2019 21:02:30 +0000
Message-ID: <62312.rc290495935@nixpkgs.nixlore.dev>
In-Reply-To: <62312.patch.9ed7c047b89a@nixpkgs.nixlore.dev>
References: <62312@nixpkgs.nixlore.dev> <62312.patch.9ed7c047b89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62312#discussion_r290495935
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfc3987/default.nix b/pkgs/development/python-modules/rfc3987/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "rfc3987";
> +  version = "1.3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "d3c4d257a560d544e9826b38bc81db676890c79ab9d7ac92b39c7a253d5ca733";
> +  };
> +

```suggestion

  doCheck = false;
```
