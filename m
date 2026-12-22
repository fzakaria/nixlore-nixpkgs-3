From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fotema: 2.4.2 -> 2.5.2
Date: Tue, 22 Dec 2026 23:55:29 +0000
Message-ID: <600580.rc5025628039@nixpkgs.nixlore.dev>
In-Reply-To: <600580.patch.188d3530d168@nixpkgs.nixlore.dev>
References: <600580@nixpkgs.nixlore.dev> <600580.patch.188d3530d168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600580#discussion_r5025628039
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222235529.ntxuEQ0R0TcU2KYEQ4lVmvjc0nObqg-frMCR1XvD044@z>

> diff --git a/pkgs/by-name/fo/fotema/package.nix b/pkgs/by-name/fo/fotema/package.nix
> @@ -18,6 +17,7 @@
>    wrapGAppsHook4,
>  
>    libadwaita,
> +  aws-lc,
>    openssl,
>    ffmpeg_8,

I think we can bump this to ffmpeg 9 too? Don't see any reason not to, it appears to work according to the PR that bumped ffmpeg-next.
