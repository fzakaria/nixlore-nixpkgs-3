From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Fri, 09 Jun 2017 14:42:05 +0000
Message-ID: <26021.rc121143449@nixpkgs.nixlore.dev>
In-Reply-To: <26021.patch.c580ab4fcf18@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev> <26021.patch.c580ab4fcf18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#discussion_r121143449
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -22,7 +22,6 @@ let
>        ++ [ ./nix-ssl-cert-file.patch ]
>        ++ optional (versionOlder version "1.1.0")
>            (if stdenv.isDarwin then ./use-etc-ssl-certs-darwin.patch else ./use-etc-ssl-certs.patch)
> -      ++ optional stdenv.isCygwin ./1.0.1-cygwin64.patch

Did you delete this patch file?
