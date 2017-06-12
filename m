From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Mon, 12 Jun 2017 17:33:02 +0000
Message-ID: <26021.rc121476564@nixpkgs.nixlore.dev>
In-Reply-To: <26021.rc121143449@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev> <26021.rc121143449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#discussion_r121476564
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -22,7 +22,6 @@ let
>        ++ [ ./nix-ssl-cert-file.patch ]
>        ++ optional (versionOlder version "1.1.0")
>            (if stdenv.isDarwin then ./use-etc-ssl-certs-darwin.patch else ./use-etc-ssl-certs.patch)
> -      ++ optional stdenv.isCygwin ./1.0.1-cygwin64.patch

Done
