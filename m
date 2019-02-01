From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: remove x86_64-darwin from platforms
Date: Fri, 01 Feb 2019 14:51:34 +0000
Message-ID: <55005.rc253075925@nixpkgs.nixlore.dev>
In-Reply-To: <55005.rc253058557@nixpkgs.nixlore.dev>
References: <55005@nixpkgs.nixlore.dev> <55005.rc253058557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55005#discussion_r253075925
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
> @@ -101,5 +101,6 @@ stdenv.mkDerivation rec {
>      license = licenses.lgpl3;
>      maintainers = with maintainers; [ kkallio henrytill vrthra ];
>      platforms = [ "x86_64-darwin" "x86_64-linux" ];
> +    broken = stdenv.isDarwin # No support yet for setting FFI lookup path

I apologize for the spam.

Never Just Make A Quick Fix.
