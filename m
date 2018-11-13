From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-globalprotect: init at 7.08
Date: Tue, 13 Nov 2018 10:54:45 +0000
Message-ID: <49927.rc232988087@nixpkgs.nixlore.dev>
In-Reply-To: <49927.patch.ef09c3d400f7@nixpkgs.nixlore.dev>
References: <49927@nixpkgs.nixlore.dev> <49927.patch.ef09c3d400f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49927#discussion_r232988087
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect-globalprotect/default.nix b/pkgs/tools/networking/openconnect-globalprotect/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ autoconf automake pkgconfig libtool ];
> +  propagatedBuildInputs = [ vpnc openssl gnutls gmp libxml2 stoken zlib ];
> +
> +  meta = {
> +    description = "VPN Client for Cisco's AnyConnect SSL VPN";
> +    homepage = http://www.infradead.org/openconnect/;
> +    license = stdenv.lib.licenses.lgpl21;
> +    maintainers = with stdenv.lib.maintainers; [ pradeepchhetri ];

Is this you, or did you agree with this person to add them as a maintainer? :)
