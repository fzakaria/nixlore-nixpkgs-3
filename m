From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-openvpn: init at 0.0.1
Date: Tue, 24 Sep 2019 01:56:58 +0000
Message-ID: <69301.rc327398140@nixpkgs.nixlore.dev>
In-Reply-To: <69301.rc327305149@nixpkgs.nixlore.dev>
References: <69301@nixpkgs.nixlore.dev> <69301.rc327305149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69301#discussion_r327398140
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/openvpn.nix b/pkgs/servers/monitoring/plugins/openvpn.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = version;
> +    sha256 = "1vz3p7nckc5k5f06nm1xfzpykhyndh2dzyagmifrzg5k478p1lpm";
> +  };
> +
> +  # no tests
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {

Thanks
