From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qogir-theme: init at 2018-11-12
Date: Thu, 27 Dec 2018 04:38:29 +0000
Message-ID: <52918.rc244081559@nixpkgs.nixlore.dev>
In-Reply-To: <52918.patch.3718e3782093@nixpkgs.nixlore.dev>
References: <52918@nixpkgs.nixlore.dev> <52918.patch.3718e3782093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52918#discussion_r244081559
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/qogir/default.nix b/pkgs/data/themes/qogir/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "qogir-${version}";
> +  version = "2018-11-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "vinceliuice";
> +    repo = "qogir-theme";

```suggestion
    repo = pname;
```
https://github.com/NixOS/nixpkgs/pull/52918/files#r244081530
