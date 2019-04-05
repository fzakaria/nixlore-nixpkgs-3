From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curseradio: init at 0.2
Date: Fri, 05 Apr 2019 20:06:22 +0000
Message-ID: <58970.rc272727384@nixpkgs.nixlore.dev>
In-Reply-To: <58970.rc272722123@nixpkgs.nixlore.dev>
References: <58970@nixpkgs.nixlore.dev> <58970.rc272722123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58970#discussion_r272727384
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/curseradio/default.nix b/pkgs/applications/audio/curseradio/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    (substituteAll {
> +      src = ./mpv.patch;
> +      inherit mpv;
> +    })
> +  ];
> +
> +  # No tests
> +  doCheck = false;

Ahh, didn't know that. Thanks for fixing! :)
