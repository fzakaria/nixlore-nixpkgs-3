From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] railcar: init at 1.0.4
Date: Mon, 10 Dec 2018 22:16:08 +0000
Message-ID: <51838.rc240402319@nixpkgs.nixlore.dev>
In-Reply-To: <51838.patch.e376aecb1ea5@nixpkgs.nixlore.dev>
References: <51838@nixpkgs.nixlore.dev> <51838.patch.e376aecb1ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51838#discussion_r240402319
X-GitHub-Login: rasendubi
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

Would it be a good idea to submit the patch upstream?
