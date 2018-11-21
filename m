From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mididings package
Date: Wed, 21 Nov 2018 23:45:59 +0000
Message-ID: <50898.rc235568257@nixpkgs.nixlore.dev>
In-Reply-To: <50898.patch.36d851408130@nixpkgs.nixlore.dev>
References: <50898@nixpkgs.nixlore.dev> <50898.patch.36d851408130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50898#discussion_r235568257
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mididings/default.nix b/pkgs/development/python-modules/mididings/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    repo = "mididings";
> +    rev = "bbec99a8c878a2a7029e78e84fc736e4a68ed5a0";
> +    sha256 = "1pdf5mib87zy7yjh9vpasja419h28wvgq6x5hw2hkm7bg9ds4p2m";
> +  };
> +  #doCheck = false;
> +  #checkPhase = ''
> +  #  echo check
> +  #'';

Please remove
