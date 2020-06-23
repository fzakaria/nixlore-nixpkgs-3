From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtklp: init at 1.3.4
Date: Tue, 23 Jun 2020 12:45:25 +0000
Message-ID: <82249.rc444194257@nixpkgs.nixlore.dev>
In-Reply-To: <82249.patch.1a4033b73c9d@nixpkgs.nixlore.dev>
References: <82249@nixpkgs.nixlore.dev> <82249.patch.1a4033b73c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82249#discussion_r444194257
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gtklp/default.nix b/pkgs/tools/misc/gtklp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/${pname}/${pname}-${version}.src.tar.gz";
> +    sha256 = "1arvnnvar22ipgnzqqq8xh0kkwyf71q2sfsf0crajpsr8a8601xy";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgconfig

```suggestion
    pkg-config
```
