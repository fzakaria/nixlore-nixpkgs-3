From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py-multihash: init at 0.2.3
Date: Mon, 13 Apr 2020 07:26:17 +0000
Message-ID: <83203.rc407356032@nixpkgs.nixlore.dev>
In-Reply-To: <83203.patch.439700b9f4ff@nixpkgs.nixlore.dev>
References: <83203@nixpkgs.nixlore.dev> <83203.patch.439700b9f4ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83203#discussion_r407356032
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-multihash/default.nix b/pkgs/development/python-modules/py-multihash/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, morphys
> +, pytest
> +, pytestcov
> +, pytestrunner
> +, six
> +, variants
> +, varint
> +}:

NIT
```suggestion
}:

```
