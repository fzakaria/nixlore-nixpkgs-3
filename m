From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.5.2 -> 2.8.0
Date: Sat, 19 Dec 2026 06:49:24 +0000
Message-ID: <604466.rc4986672069@nixpkgs.nixlore.dev>
In-Reply-To: <604466.patch.30bd9e3274df@nixpkgs.nixlore.dev>
References: <604466@nixpkgs.nixlore.dev> <604466.patch.30bd9e3274df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604466#discussion_r4986672069
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219064924.dLTPv1FS5MFky626PvfgbKe4rpJD-eO0vQKpOepe2iI@z>

> diff --git a/pkgs/by-name/ni/nitrokey-app2/package.nix b/pkgs/by-name/ni/nitrokey-app2/package.nix
> @@ -17,14 +17,14 @@ in
>  
>  python3Packages.buildPythonApplication rec {

We should probably get rid of the `rec` for the fixed point if possible now too
