From: "numkem" <numkem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tellico: init at 3.3.0
Date: Mon, 27 Apr 2020 22:05:25 +0000
Message-ID: <86128.rc416181698@nixpkgs.nixlore.dev>
In-Reply-To: <86128.rc415968162@nixpkgs.nixlore.dev>
References: <86128@nixpkgs.nixlore.dev> <86128.rc415968162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86128#discussion_r416181698
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tellico/default.nix b/pkgs/applications/misc/tellico/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    exempi
> +    extra-cmake-modules
> +    libcdio
> +    kdeApplications.libkcddb
> +    poppler
> +  ];
> +
> +  meta = {

Done!
