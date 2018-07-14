From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] charles: init at 4.2.6
Date: Sat, 14 Jul 2018 06:17:44 +0000
Message-ID: <43502.rc202507553@nixpkgs.nixlore.dev>
In-Reply-To: <43502.patch.d21216076254@nixpkgs.nixlore.dev>
References: <43502@nixpkgs.nixlore.dev> <43502.patch.d21216076254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43502#discussion_r202507553
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    url = "https://www.charlesproxy.com/assets/release/${version}/charles-proxy-${version}.tar.gz";
> +    sha256 = "1hjfimyr9nnbbxadwni02d2xl64ybarh42l1g6hlslq5qwl8ywzb";
> +  };
> +
> +  installPhase = ''
> +    mkdir -pv $out/bin
> +
> +    cat > $out/bin/charles << EOF

done
