From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-cross: init at 2020-01-16
Date: Tue, 31 Mar 2020 15:21:55 +0000
Message-ID: <79454.rc401000745@nixpkgs.nixlore.dev>
In-Reply-To: <79454.patch.9acb7daac221@nixpkgs.nixlore.dev>
References: <79454@nixpkgs.nixlore.dev> <79454.patch.9acb7daac221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79454#discussion_r401000745
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/spirv-cross/default.nix b/pkgs/tools/graphics/spirv-cross/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "spirv-cross";
> +  version = "2020-02-26";
> +
> +  src = fetchFromGitHub {
> +    owner = "KhronosGroup";
> +    repo = "SPIRV-Cross";
> +    rev = "${version}";

```suggestion
    rev = version";
```
