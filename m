From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] opencascade-occt: init at 7.3.0p2
Date: Sun, 17 Feb 2019 19:49:25 +0000
Message-ID: <55561.rc257520054@nixpkgs.nixlore.dev>
In-Reply-To: <55561.patch.05bc231b3009@nixpkgs.nixlore.dev>
References: <55561@nixpkgs.nixlore.dev> <55561.patch.05bc231b3009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55561#discussion_r257520054
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade-occt/default.nix b/pkgs/development/libraries/opencascade-occt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, mesa_glu
> +, libXext
> +, libXmu
> +, libXi
> +, doxygen
> +}:
> +
> +let version = "7.3.0";

```suggestion
let version = "7.3.0p2";
```
