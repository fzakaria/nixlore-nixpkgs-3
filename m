From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.xmodem: init at 0.4.5
Date: Mon, 06 Jan 2020 02:22:40 +0000
Message-ID: <76924.rc363138721@nixpkgs.nixlore.dev>
In-Reply-To: <76924.patch.b656da1683bd@nixpkgs.nixlore.dev>
References: <76924@nixpkgs.nixlore.dev> <76924.patch.b656da1683bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76924#discussion_r363138721
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmodem/default.nix b/pkgs/development/python-modules/xmodem/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "8b7ca0f45cdf0f5e7212a60931c98b333da5ef2fc6702a5d10c51b9fc52ce91c";
> +  };
> +
> +  # Tests are deprecated and zero tests are run
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "pure python implementation of the XMODEM protocol";

```suggestion
    description = "Pure python implementation of the XMODEM protocol";
```
