From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sun, 04 Oct 2020 12:26:11 +0000
Message-ID: <84324.rc499241242@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.842ad7258a13@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.842ad7258a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r499241242
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/icecream/default.nix b/pkgs/servers/icecream/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0sl4g0qrk32739b8447gzx7dkpaygndpjssfaj7nbnvbismg1yf0";
> +  };
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ autoreconfHook docbook2x ];
> +  buildInputs = [ libarchive libcap_ng lzo zstd docbook_xml_dtd_45 ];
> +
> +  meta = with stdenv.lib; {

`maintainer`?
