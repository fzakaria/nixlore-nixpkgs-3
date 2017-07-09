From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hotspot: init at 1.0.0
Date: Sun, 09 Jul 2017 14:00:31 +0000
Message-ID: <27181.rc126305488@nixpkgs.nixlore.dev>
In-Reply-To: <27181.rc126091558@nixpkgs.nixlore.dev>
References: <27181@nixpkgs.nixlore.dev> <27181.rc126091558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27181#discussion_r126305488
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    kitemviews
> +    libelf
> +    qtbase
> +    threadweaver
> +  ];
> +  nativeBuildInputs = [ makeQtWrapper ];
> +
> +  patchPhase = ''

Fixed.
