From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-tui: 0.9.0 -> 0.10.0
Date: Sat, 30 Nov 2019 17:59:13 +0000
Message-ID: <74739.rc352296620@nixpkgs.nixlore.dev>
In-Reply-To: <74739.patch.dafee5259d9a@nixpkgs.nixlore.dev>
References: <74739@nixpkgs.nixlore.dev> <74739.patch.dafee5259d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74739#discussion_r352296620
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-tui/default.nix b/pkgs/applications/audio/spotify-tui/default.nix
> @@ -1,20 +1,21 @@
> [...]
>    };
>  
> -  cargoSha256 = "1rb4dl9zn3xx2yrapx5cfsli93ggmdq8w9fqi8cy8giyja1mnqfl";
> +  cargoSha256 = "140m3pryvbc96xvl5ymz68msrx93rmvvy0y8skvc40yxwl401inc";
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ openssl ]
> +  buildInputs = [ openssl python3 ]

please move `python3` to `nativeBuildInputs`. Besides that, LGTM
