From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sun, 17 May 2020 10:18:42 +0000
Message-ID: <87887.rc426243377@nixpkgs.nixlore.dev>
In-Reply-To: <87887.rc426189836@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.rc426189836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426243377
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +
> +  pname = "OTPGen";
> +  version = "0.9.3";
> +
> +  meta = {

Fixed here https://github.com/NixOS/nixpkgs/pull/87887/commits/9aefdb5d5ba41f89b1d57a6c538ec16a25fffe03
Unsure of uncovered attribute depsBuildBuild, choosed to place it between nativeBuildInputs and buildInputs meanwhile.
