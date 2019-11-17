From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspace: init at 1.1.4
Date: Sun, 17 Nov 2019 22:53:18 +0000
Message-ID: <73564.rc347165259@nixpkgs.nixlore.dev>
In-Reply-To: <73564.rc347148102@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev> <73564.rc347148102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564#discussion_r347165259
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyperspace/default.nix b/pkgs/applications/misc/hyperspace/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    gdk-pixbuf
> +    # more
> +    nss nspr
> +    libXScrnSaver
> +    alsaLib
> +  ];
> +
> +  runtimeDependencies = [ libGL udev.lib ];

Apparently it's documented but I didn't either! Found it in other expressions when trying to fix some issue while packaging haha :).
