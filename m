From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sat, 16 May 2020 13:27:38 +0000
Message-ID: <87887.rc426153596@nixpkgs.nixlore.dev>
In-Reply-To: <87887.r413076751@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.r413076751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426153596
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  , pkg-config
> +  , cryptopp
> +  , qtbase
> +}:
> +
> +stdenv.mkDerivation {
> +
> +  name = "OTPGen";

```suggestion
  pname = "OTPGen";
  version = "0.9.3";
```
The package version should be in the metadata. This is the preferred convention right now
