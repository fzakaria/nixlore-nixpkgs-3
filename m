From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] railcar: init at 1.0.4
Date: Mon, 10 Dec 2018 22:17:57 +0000
Message-ID: <51838.rc240402911@nixpkgs.nixlore.dev>
In-Reply-To: <51838.rc240402319@nixpkgs.nixlore.dev>
References: <51838@nixpkgs.nixlore.dev> <51838.rc240402319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51838#discussion_r240402911
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/railcar/default.nix b/pkgs/applications/virtualization/railcar/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "09zn160qxd7760ii6rs5nhr00qmaz49x1plclscznxh9hinyjyh9";
> +  };
> +  
> +  cargoSha256 = "16f3ys0zzha8l5jdklmrqivl8hmrb9qgqgzcm3jn06v45hls9lan";
> +
> +  buildInputs = [ libseccomp ];
> +  cargoPatches = [ ./cargo-lock.patch ];

See https://github.com/oracle/railcar/pull/44
