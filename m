From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.varint: init at 1.0.2
Date: Wed, 08 Apr 2020 18:03:45 +0000
Message-ID: <83197.rc405713434@nixpkgs.nixlore.dev>
In-Reply-To: <83197.patch.5f5453db37a7@nixpkgs.nixlore.dev>
References: <83197@nixpkgs.nixlore.dev> <83197.patch.5f5453db37a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83197#discussion_r405713434
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/varint/default.nix b/pkgs/development/python-modules/varint/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version ;
> +    sha256 = "a6ecc02377ac5ee9d65a6a8ad45c9ff1dac8ccee19400a5950fb51d594214ca5";
> +  };
> +  # No tests are available
> +  doCheck = false;
> +  pythonImportsCheck = [ "varint" ];

```suggestion
  pythonImportsCheck = [ "varint" ];

```
