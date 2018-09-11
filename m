From: "bitmappergit" <bitmappergit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dart: 1.24.3 -> 2.0.0
Date: Tue, 11 Sep 2018 15:50:13 +0000
Message-ID: <46526.rc216721066@nixpkgs.nixlore.dev>
In-Reply-To: <46526.rc216719049@nixpkgs.nixlore.dev>
References: <46526@nixpkgs.nixlore.dev> <46526.rc216719049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46526#discussion_r216721066
X-GitHub-Login: bitmappergit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -25,6 +25,14 @@ let
> [...]
>        sha256 = "d67b8f8f9186e7d460320e6bce25ab343c014b6af4b2f61369ee83755d4da528";
>      };
> +    "2.0.0-x86_64-linux" = fetchurl {
> +      url = "{$stable}/${version}/sdk/dartsdk-linux-x64-release.zip";
> +      sha256 = "4014a1e8755d2d32cc1573b731a4a53acdf6dfca3e26ee437f63fe768501d336";
> +    };
> +    "2.0.0-i686-linux" = fetchurl {
> +      url = "{$stable}/${version}/sdk/dartsdk-linux-ia32-release.zip";

sorry for causing so many problems with this, it's been a little hectic not being able to fix things because my internet is spotty right now
