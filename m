From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_acgtk:_1.5.0_=E2=86=92_1.5.1?=
Date: Mon, 02 Mar 2020 18:30:02 +0000
Message-ID: <81539.rc386570161@nixpkgs.nixlore.dev>
In-Reply-To: <81539.patch.940f92bce546@nixpkgs.nixlore.dev>
References: <81539@nixpkgs.nixlore.dev> <81539.patch.940f92bce546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81539#discussion_r386570161
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/acgtk/default.nix b/pkgs/applications/science/logic/acgtk/default.nix
> @@ -2,23 +2,23 @@
>  
>  stdenv.mkDerivation {
>  
> -  name = "acgtk-1.5.0";
> +  name = "acgtk-1.5.1";

```suggestion
  pname = "acgtk";
  version = "1.5.1";
```
