From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: init at 4.17.1
Date: Mon, 08 Jul 2019 18:21:41 +0000
Message-ID: <64453.rc301236418@nixpkgs.nixlore.dev>
In-Reply-To: <64453.patch.780b84189df1@nixpkgs.nixlore.dev>
References: <64453@nixpkgs.nixlore.dev> <64453.patch.780b84189df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64453#discussion_r301236418
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpp-utilities/default.nix b/pkgs/development/libraries/cpp-utilities/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "cpp-utilities-${version}";
> +  version = "4.17.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Martchus";
> +    repo = "cpp-utilities";

```suggestion
    repo = pname;
```
