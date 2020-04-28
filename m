From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: init at 1.7.8
Date: Tue, 28 Apr 2020 22:06:53 +0000
Message-ID: <85492.rc416952888@nixpkgs.nixlore.dev>
In-Reply-To: <85492.patch.939f72a8f4dd@nixpkgs.nixlore.dev>
References: <85492@nixpkgs.nixlore.dev> <85492.patch.939f72a8f4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85492#discussion_r416952888
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    xorg.libXtst
> +    xorg.libXScrnSaver
> +    xorg.libxkbfile
> +    alsaLib
> +    db
> +    libkrb5
> +    libsecret
> +  ];

Sort these & other package lists below alphabetically
