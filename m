From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-viewer: init at 3.3.0
Date: Sun, 24 Sep 2017 02:40:30 +0000
Message-ID: <29700.rc140645833@nixpkgs.nixlore.dev>
In-Reply-To: <29700.patch.0ef6f5f22ea9@nixpkgs.nixlore.dev>
References: <29700@nixpkgs.nixlore.dev> <29700.patch.0ef6f5f22ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29700#discussion_r140645833
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -15501,6 +15501,32 @@ let self = _self // overrides; _self = with self; {
> [...]
> +      LWPProtocolHttps
> +      DataDump
> +      JSON
> +    ];
> +
> +    meta = {
> +      inherit version;
> +      description = "A lightweight application for searching and streaming videos from YouTube.";

Description should have no period at the end.
