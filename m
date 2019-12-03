From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmacct: init at 1.7.3
Date: Tue, 03 Dec 2019 18:17:32 +0000
Message-ID: <64849.rc353343228@nixpkgs.nixlore.dev>
In-Reply-To: <64849.rc352873375@nixpkgs.nixlore.dev>
References: <64849@nixpkgs.nixlore.dev> <64849.rc352873375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64849#discussion_r353343228
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pmacct/default.nix b/pkgs/tools/networking/pmacct/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "pmacct is a small set of multi-purpose passive network monitoring tools";
> +    longDescription = ''
> +      pmacct is a small set of multi-purpose passive network monitoring tools
> +      [NetFlow IPFIX sFlow libpcap BGP BMP RPKI IGP Streaming Telemetry]
> +    '';
> +    homepage = http://www.pmacct.net/;

Now following nixos/rfcs#45.
