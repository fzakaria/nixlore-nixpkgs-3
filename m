From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra: 20180923->20181215
Date: Wed, 19 Dec 2018 18:01:40 +0000
Message-ID: <52531.rc243018048@nixpkgs.nixlore.dev>
In-Reply-To: <52531.patch.2df9920c7983@nixpkgs.nixlore.dev>
References: <52531@nixpkgs.nixlore.dev> <52531.patch.2df9920c7983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52531#discussion_r243018048
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
> @@ -5,7 +5,7 @@
>  
>  stdenv.mkDerivation rec {
>    name = "openra-${version}";

```suggestion
   pname = "openra";
```
