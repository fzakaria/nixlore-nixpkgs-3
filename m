From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] betterlockscreen: init at 3.0.1
Date: Thu, 31 Jan 2019 09:42:22 +0000
Message-ID: <54966.rc252594907@nixpkgs.nixlore.dev>
In-Reply-To: <54966.rc252591306@nixpkgs.nixlore.dev>
References: <54966@nixpkgs.nixlore.dev> <54966.rc252591306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54966#discussion_r252594907
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/betterlockscreen/default.nix b/pkgs/misc/screensavers/betterlockscreen/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "betterlockscreen";
> +    rev = version;
> +    sha256 = "0jc8ifb69shmd0avx6vny4m1w5dfxkkf5vnm7qcrmc8yflb0s3z6";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  patches = [ src = ./replace-i3lock.patch ];

Sorry that is a complete oversight from me. Should be resolved now!
