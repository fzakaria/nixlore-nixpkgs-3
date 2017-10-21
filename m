From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xosview2: init at 2.2.2
Date: Sat, 21 Oct 2017 05:34:24 +0000
Message-ID: <30629.rc146097263@nixpkgs.nixlore.dev>
In-Reply-To: <30629.patch.5bc4ef873717@nixpkgs.nixlore.dev>
References: <30629@nixpkgs.nixlore.dev> <30629.patch.5bc4ef873717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30629#discussion_r146097263
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xosview2/default.nix b/pkgs/tools/X11/xosview2/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      other host is an operating system not running an X server inside a
> +      virtual machine running on a physically different host. If you can
> +      connect to it on a network, then you can popup an xosview instance and
> +      monitor what is going on.
> +    '';
> +    homepage = "http://xosview.sourceforge.net/index.html";
> +    license = stdenv.lib.licenses.gpl1;
> +    maintainers = [ stdenv.lib.maintainers.seanz ];

`seanz` here needs to be updated to `SeanZicari`. :wink:
