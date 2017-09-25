From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-viewer: init at 3.3.0
Date: Mon, 25 Sep 2017 13:46:57 +0000
Message-ID: <29700.rc140779951@nixpkgs.nixlore.dev>
In-Reply-To: <29700.patch.0ef6f5f22ea9@nixpkgs.nixlore.dev>
References: <29700@nixpkgs.nixlore.dev> <29700.patch.0ef6f5f22ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29700#discussion_r140779951
X-GitHub-Login: vyp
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

Sorry I didn't mention this earlier, but it would be nice to have a homepage attribute under meta as well:

    homepage = http://www.webupd8.org/2015/02/youtube-viewer-complete-youtube-client.html;

(Either that URL or the URL to the github page.)
