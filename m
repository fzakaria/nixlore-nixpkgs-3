From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix redirected urls (again)
Date: Wed, 25 Mar 2020 20:18:42 +0000
Message-ID: <82993.rc398142328@nixpkgs.nixlore.dev>
In-Reply-To: <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
References: <82993@nixpkgs.nixlore.dev> <82993.patch.5b49816cf4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82993#discussion_r398142328
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/vbam/default.nix b/pkgs/misc/emulators/vbam/default.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
>      description = "A merge of the original Visual Boy Advance forks";
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ lassulus ];
> -    homepage = http://vba-m.com/;
> +    homepage = https://vba-m.com/;

```suggestion
    homepage = "https://vba-m.com/";
```
