From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-viewer: init at 3.3.0
Date: Mon, 25 Sep 2017 15:07:47 +0000
Message-ID: <29700.rc140804526@nixpkgs.nixlore.dev>
In-Reply-To: <29700.rc140779951@nixpkgs.nixlore.dev>
References: <29700@nixpkgs.nixlore.dev> <29700.rc140779951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29700#discussion_r140804526
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -15501,6 +15501,31 @@ let self = _self // overrides; _self = with self; {
> [...]
> +      LWP
> +      LWPProtocolHttps
> +      DataDump
> +      JSON
> +    ];
> +
> +    meta = {
> +      description = "A lightweight application for searching and streaming videos from YouTube";

No problem. Took the github page because it seems newer. and rebased again.
