From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Tue, 20 Nov 2018 13:27:16 +0000
Message-ID: <50834.rc235000405@nixpkgs.nixlore.dev>
In-Reply-To: <50834.rc234999011@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev> <50834.rc234999011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#discussion_r235000405
X-GitHub-Login: pmiddend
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

Probably? I had no specific reason to include them, so I could just remove them.
