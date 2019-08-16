From: "ealasu" <ealasu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apfs-fuse: init at 20190723
Date: Fri, 16 Aug 2019 00:35:58 +0000
Message-ID: <66661.rc314548747@nixpkgs.nixlore.dev>
In-Reply-To: <66661.rc314480383@nixpkgs.nixlore.dev>
References: <66661@nixpkgs.nixlore.dev> <66661.rc314480383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66661#discussion_r314548747
X-GitHub-Login: ealasu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/apfs-fuse/default.nix b/pkgs/tools/filesystems/apfs-fuse/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "apfs-fuse-${version}";
> +  version = "20190723"; # No release tags yet, so just using date of last commit
> +
> +  src = fetchFromGitHub {
> +    owner = "sgan81";
> +    repo = "apfs-fuse";

Left it as-is, because I changed `pname` to "apfs-fuse-unstable".
