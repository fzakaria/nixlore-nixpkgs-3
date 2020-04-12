From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agedu: 20180918 -> 20200206
Date: Sun, 12 Apr 2020 17:53:14 +0000
Message-ID: <85062.rc407231512@nixpkgs.nixlore.dev>
In-Reply-To: <85062.patch.3794b600252c@nixpkgs.nixlore.dev>
References: <85062@nixpkgs.nixlore.dev> <85062.patch.3794b600252c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85062#discussion_r407231512
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/agedu/default.nix b/pkgs/tools/misc/agedu/default.nix
> @@ -1,15 +1,15 @@
> [...]
>  let
> -  date = "20180918";
> -  rev = "80c7beb";
> +  date = "20200206";
> +  rev = "963bc9d";
>  in
>  stdenv.mkDerivation {
>    name = "agedu-${date}.${rev}";

```suggestion
  pname = "agedu";
  version = "unstable-2020-02-06";
```
is more standard I think.
