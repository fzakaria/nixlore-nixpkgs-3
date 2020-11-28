From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola: init at 3.0.1h
Date: Sat, 28 Nov 2020 04:57:49 +0000
Message-ID: <45580.rc531872324@nixpkgs.nixlore.dev>
In-Reply-To: <45580.patch.260bb072119b@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev> <45580.patch.260bb072119b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580#discussion_r531872324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mbrola/default.nix b/pkgs/applications/misc/mbrola/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +	};
> +in
> +
> +stdenv.mkDerivation rec {
> +
> +pname = "mbrola";
> +name = "${pname}-${version}";
> +version = "3.0.1h";

```suggestion
pname = "mbrola";
version = "3.0.1h";
```
