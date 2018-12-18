From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Tue, 18 Dec 2018 00:21:29 +0000
Message-ID: <51796.rc242366877@nixpkgs.nixlore.dev>
In-Reply-To: <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r242366877
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dsview/libsigrokdecode4dsl.nix b/pkgs/applications/science/electronics/dsview/libsigrokdecode4dsl.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];
> +
> +  buildInputs = [
> +    python3 glib check
> +  ];
> +
> +}

This one is still missing the `meta` attribute
