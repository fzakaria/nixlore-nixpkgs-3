From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: 1.8.5 -> 1.8.9
Date: Mon, 07 Jan 2019 03:38:02 +0000
Message-ID: <53532.rc245543234@nixpkgs.nixlore.dev>
In-Reply-To: <53532.patch.a099d3891c99@nixpkgs.nixlore.dev>
References: <53532@nixpkgs.nixlore.dev> <53532.patch.a099d3891c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53532#discussion_r245543234
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tilix/no-dub.patch b/pkgs/applications/misc/tilix/no-dub.patch
> @@ -0,0 +1,26 @@
> [...]
> +index feff315..cb92631 100644
> +--- a/meson.build
> ++++ b/meson.build
> +@@ -93,12 +93,8 @@ source_root = meson.source_root()
> + sources_dir = include_directories('source/')
> + 
> + # Dependencies
> +-# Note relying on dub to fetch and build dependencies before running meson build is temporary due to a bug in Meson 0.48

I asked for clarification about the bug: 
https://github.com/gnunn1/tilix/commit/4092dfc7df6f8a2d2c90b29cf43995daac080a04#commitcomment-31853141
