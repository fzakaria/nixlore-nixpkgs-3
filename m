From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitqlient: init at 1.1.0
Date: Sat, 13 Mar 2021 11:35:10 +0000
Message-ID: <86706.rc593739906@nixpkgs.nixlore.dev>
In-Reply-To: <86706.patch.f1836038d876@nixpkgs.nixlore.dev>
References: <86706@nixpkgs.nixlore.dev> <86706.patch.f1836038d876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86706#discussion_r593739906
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitqlient/default.nix b/pkgs/applications/version-management/gitqlient/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, qtbase, qmake
> +}:
> +
> +with stdenv.lib;
> +
> +mkDerivation rec {
> +  pname = "GitQlient";
> +  version = "1.1.0";

```suggestion
  version = "1.3.0";
```
