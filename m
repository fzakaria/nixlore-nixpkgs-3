From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qolibri: 2018-11-14 -> 2019-07-22
Date: Tue, 10 Sep 2019 21:29:24 +0000
Message-ID: <67882.rc322971308@nixpkgs.nixlore.dev>
In-Reply-To: <67882.rc322295606@nixpkgs.nixlore.dev>
References: <67882@nixpkgs.nixlore.dev> <67882.rc322295606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67882#discussion_r322971308
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qolibri/default.nix b/pkgs/applications/misc/qolibri/default.nix
> @@ -3,13 +3,13 @@
>  
>  stdenv.mkDerivation rec {

Thanks. I didn't see a failure at runtime for some reason, but I have updated it to use `mkDerivation`.
