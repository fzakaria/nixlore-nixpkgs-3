From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initial ghidra-9.0
Date: Tue, 26 Mar 2019 17:42:50 +0000
Message-ID: <56959.rc269234119@nixpkgs.nixlore.dev>
In-Reply-To: <56959.patch.2385d153bab7@nixpkgs.nixlore.dev>
References: <56959@nixpkgs.nixlore.dev> <56959.patch.2385d153bab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56959#discussion_r269234119
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pkg_path = "$out/lib/ghidra";
> +
> +in stdenv.mkDerivation {
> +
> +  name = "ghidra-9.0";
> +
> +  src = fetchurl {
> +    url = https://ghidra-sre.org/ghidra_9.0_PUBLIC_20190228.zip;

Yes. See `pkgs/build-support/fetchurl/mirrors.nix`.
