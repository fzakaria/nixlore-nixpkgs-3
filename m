From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qolibri: 2018-11-14 -> 2019-07-22
Date: Mon, 09 Sep 2019 15:06:35 +0000
Message-ID: <67882.rc322295606@nixpkgs.nixlore.dev>
In-Reply-To: <67882.patch.939960b0facc@nixpkgs.nixlore.dev>
References: <67882@nixpkgs.nixlore.dev> <67882.patch.939960b0facc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67882#discussion_r322295606
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qolibri/default.nix b/pkgs/applications/misc/qolibri/default.nix
> @@ -3,13 +3,13 @@
>  
>  stdenv.mkDerivation rec {

```suggestion
mkDerivation rec {
```

And the application will automatically be wrapped (currently fails at runtime).
Preferably in a separate commit.
