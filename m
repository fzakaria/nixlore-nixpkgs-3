From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sun, 17 May 2020 18:35:09 +0000
Message-ID: <87887.rc426291040@nixpkgs.nixlore.dev>
In-Reply-To: <87887.rc426286586@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.rc426286586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426291040
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  , stdenv
> +  , makeWrapper
> +  , fetchFromGitHub
> +  , fetchpatch
> +  , cmake
> +  , pkg-config
> +  , cryptopp
> +  , qtbase

New format here https://github.com/NixOS/nixpkgs/pull/87887/commits/c47c42adbf6b03724ae21117c50ae2c895a9518a
