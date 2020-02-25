From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stlink: 1.5.1 -> 1.6.0
Date: Tue, 25 Feb 2020 01:39:53 +0000
Message-ID: <80999.rc383614215@nixpkgs.nixlore.dev>
In-Reply-To: <80999.patch.e6b9c8d9498b@nixpkgs.nixlore.dev>
References: <80999@nixpkgs.nixlore.dev> <80999.patch.e6b9c8d9498b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80999#discussion_r383614215
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -13,8 +13,8 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "texane";
>      repo = "stlink";
> -    rev = "v1.5.1";
> -    sha256 = "1d5gxiqpsm8fc105cxlp27af9fk339fap5h6nay21x5a7n61jgyc";
> +    rev = "v1.6.0";

```suggestion
    rev = "v${version}";
```
