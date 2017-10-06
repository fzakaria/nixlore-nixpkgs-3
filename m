From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u3-tool: init at 0.3
Date: Fri, 06 Oct 2017 11:15:24 +0000
Message-ID: <30157.rc143166200@nixpkgs.nixlore.dev>
In-Reply-To: <30157.patch.be86af09b4f6@nixpkgs.nixlore.dev>
References: <30157@nixpkgs.nixlore.dev> <30157.patch.be86af09b4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30157#discussion_r143166200
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/u3-tool/default.nix b/pkgs/tools/filesystems/u3-tool/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/${pname}/${name}.tar.gz";
> +    sha256 = "1p9c9kibd1pdbdfa0nd0i3n7bvzi3xg0chm38jg3xfl8gsn0390f";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Tool for controlling the special features of a 'U3 smart drive' USB Flash disk.";

Description should not have a period at the end.
