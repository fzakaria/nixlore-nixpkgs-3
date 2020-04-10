From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 9.1 -> 9.1.2
Date: Fri, 10 Apr 2020 19:32:41 +0000
Message-ID: <84925.rc406909086@nixpkgs.nixlore.dev>
In-Reply-To: <84925.patch.ec88246d1aae@nixpkgs.nixlore.dev>
References: <84925@nixpkgs.nixlore.dev> <84925.patch.ec88246d1aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84925#discussion_r406909086
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, unzip, lib, makeWrapper, autoPatchelfHook
> +{ stdenv, fetchzip, lib, makeWrapper, autoPatchelfHook

```suggestion
{ stdenv, fetchurl, lib, makeWrapper, autoPatchelfHook
```
```
undefined variable 'fetchurl' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/hetzner-sb65-1083082-hel1-dc2/pkgs/tools/security/ghidra/default.nix:21:9
```
