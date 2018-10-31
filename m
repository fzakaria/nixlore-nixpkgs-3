From: "CharlesHD" <CharlesHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmusfm: init at 2018-10-11
Date: Wed, 31 Oct 2018 15:00:45 +0000
Message-ID: <49467.rc229732095@nixpkgs.nixlore.dev>
In-Reply-To: <49467.rc229704803@nixpkgs.nixlore.dev>
References: <49467@nixpkgs.nixlore.dev> <49467.rc229704803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49467#discussion_r229732095
X-GitHub-Login: CharlesHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cmusfm/default.nix b/pkgs/applications/audio/cmusfm/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      Configuration:
> +      + run `cmusfm init` to generate configuration file under ~/.config/cmus/cmusfm.conf
> +      + Inside cmus run `:set status_display_program=cmusfm` to set up cmusfm
> +    '';
> +    homepage = https://github.com/Arkq/cmusfm/;
> +    maintainers = with stdenv.lib.maintainers; [ CharlesHD ];
> +    license = stdenv.lib.licenses.gpl3Plus;
> +  };

Added.
