From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pivx wallet pivx: 3.2.0 -> 3.4.0
Date: Fri, 11 Oct 2019 13:27:39 +0000
Message-ID: <67412.rc333990166@nixpkgs.nixlore.dev>
In-Reply-To: <67412.patch.7612677f3501@nixpkgs.nixlore.dev>
References: <67412@nixpkgs.nixlore.dev> <67412.patch.7612677f3501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67412#discussion_r333990166
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/pivx.nix b/pkgs/applications/blockchains/pivx.nix
> @@ -50,12 +56,9 @@ stdenv.mkDerivation rec {
> [...]
> +    # TODO
>      # upstream doesn't support newer openssl versions
>      # https://github.com/PIVX-Project/PIVX/issues/748
> -    # "Your system is most probably using openssl 1.1 which is not the
> -    # officialy supported version. Either use 1.0.1 or run again configure
> -    # with the given option."
> -    broken = true;
> +    # openssl_1_0_2 should be replaced with opennsl ASAP

```suggestion
    # openssl_1_0_2 should be replaced with openssl ASAP
```
