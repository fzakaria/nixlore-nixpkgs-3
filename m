From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Tue, 20 Nov 2018 13:23:09 +0000
Message-ID: <50834.rc234999011@nixpkgs.nixlore.dev>
In-Reply-To: <50834.patch.5f5e3a1bf2e0@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev> <50834.patch.5f5e3a1bf2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#discussion_r234999011
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pyca/default.nix b/pkgs/applications/video/pyca/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    flask
> +  ];
> +  meta = with stdenv.lib; {
> +    description = "A fully functional Opencast capture agent written in Python";
> +    homepage = https://github.com/opencast/pyCA;
> +    license = licenses.lgpl3;
> +    maintainers = with maintainers; [ pmiddend ];
> +    platforms = platforms.darwin ++ platforms.linux;

The platforms bit can probably go.
