From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xandikos: add tests and module
Date: Sat, 11 Jan 2020 15:10:53 +0000
Message-ID: <76178.rc365526311@nixpkgs.nixlore.dev>
In-Reply-To: <76178.rc365523641@nixpkgs.nixlore.dev>
References: <76178@nixpkgs.nixlore.dev> <76178.rc365523641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76178#discussion_r365526311
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
> @@ -0,0 +1,148 @@
> [...]
> +      };
> +
> +      address = mkOption {
> +        type = types.str;
> +        default = "localhost";
> +        description = ''
> +          The IP address on which Xandikos will listen.
> +          If empty, listens on localhost.

Should have been better worded "if not set". Changed to "By default listens on localhost". Thanks.
