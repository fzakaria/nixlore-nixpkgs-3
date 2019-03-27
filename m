From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add licenses
Date: Wed, 27 Mar 2019 12:40:02 +0000
Message-ID: <58434.rc269539770@nixpkgs.nixlore.dev>
In-Reply-To: <58434.patch.60752bebcbe1@nixpkgs.nixlore.dev>
References: <58434@nixpkgs.nixlore.dev> <58434.patch.60752bebcbe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58434#discussion_r269539770
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clisp/default.nix b/pkgs/development/interpreters/clisp/default.nix
> @@ -99,5 +99,6 @@ stdenv.mkDerivation rec {
>      platforms = stdenv.lib.platforms.unix;
>      # problems on Darwin: https://github.com/NixOS/nixpkgs/issues/20062
>      broken = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64;
> +    licenses = stdenv.lib.licenses.gpl2;

```suggestion
    license = stdenv.lib.licenses.gpl2;
```
