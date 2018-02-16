From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] idsk : init at unstable-2018-02-11
Date: Fri, 16 Feb 2018 16:18:17 +0000
Message-ID: <35045.rc168801505@nixpkgs.nixlore.dev>
In-Reply-To: <35045.patch.5088917402d7@nixpkgs.nixlore.dev>
References: <35045@nixpkgs.nixlore.dev> <35045.patch.5088917402d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35045#discussion_r168801505
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/idsk/default.nix b/pkgs/tools/filesystems/idsk/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +
> +	pname = "idsk";
> +  version = "0.16";
> +  rev = "1846729ac3432aa8c2c0525be45cfff8a513e007";
> +  short_rev = "${builtins.substring 0 7 rev}";
> +	name = "${pname}-${version}-${short_rev}";

indentation is off here
