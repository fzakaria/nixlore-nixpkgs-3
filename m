From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renoise: add mpg123 to runtime deps
Date: Tue, 27 Nov 2018 19:44:38 +0000
Message-ID: <47435.rc236818821@nixpkgs.nixlore.dev>
In-Reply-To: <47435.rc236258279@nixpkgs.nixlore.dev>
References: <47435@nixpkgs.nixlore.dev> <47435.rc236258279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47435#discussion_r236818821
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -56,11 +58,12 @@ stdenv.mkDerivation rec {
>      ln -s $out/renoise $out/bin/renoise
>  
>      patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath $out/lib $out/renoise

Fixed in af31c4ef4c9b374ef7538179601c0b827e9a6efc
