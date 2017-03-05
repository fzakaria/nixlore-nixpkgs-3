From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unshield: 1.3 -> 1.4.2
Date: Sun, 05 Mar 2017 20:40:07 +0000
Message-ID: <23461.rc104323764@nixpkgs.nixlore.dev>
In-Reply-To: <23461.patch.bbff3b00bcb5@nixpkgs.nixlore.dev>
References: <23461@nixpkgs.nixlore.dev> <23461.patch.bbff3b00bcb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23461#discussion_r104323764
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unshield/default.nix b/pkgs/tools/archivers/unshield/default.nix
> @@ -1,30 +1,23 @@
> [...]
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ zlib openssl ];
>  
>    meta = with stdenv.lib; {
>      description = "Tool and library to extract CAB files from InstallShield installers";
> -    homepage = https://github.com/twogood/unshield;
> +    homepage = "https://github.com/twogood/unshield";

Why this change?
