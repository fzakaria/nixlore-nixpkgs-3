From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioprocessing: init at 1.0.1
Date: Sat, 27 Oct 2018 12:42:04 +0000
Message-ID: <49170.rc228711802@nixpkgs.nixlore.dev>
In-Reply-To: <49170.patch.c70d894de588@nixpkgs.nixlore.dev>
References: <49170@nixpkgs.nixlore.dev> <49170.patch.c70d894de588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49170#discussion_r228711802
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioprocessing/default.nix b/pkgs/development/python-modules/aioprocessing/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1yq1gfsky2kjimwdmzqk893sp6387vbl4bw0sbha5hl6cm3jp5dn";
> +  };
> +
> +  meta = {
> +    description = "A library that integrates the multiprocessing module with asyncio";
> +    homepage = https://github.com/dano/aioprocessing;
> +    license = with lib.licenses; [ bsd2 ];

```suggestion
    license = lib.licenses.bsd2;
```
