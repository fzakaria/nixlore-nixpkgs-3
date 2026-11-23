From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2026.5.6 -> 2026.8.7
Date: Mon, 23 Nov 2026 07:22:59 +0000
Message-ID: <580618.rc4662797465@nixpkgs.nixlore.dev>
In-Reply-To: <580618.rc4420188019@nixpkgs.nixlore.dev>
References: <580618@nixpkgs.nixlore.dev> <580618.rc4420188019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580618#discussion_r4662797465
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123072259.CokJ7uSoj1HzWD9BQPYuVsBgGaTYzOa8HULnjcYKOwg@z>

> diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
> @@ -1,11 +1,11 @@
>  {
> -  buildGoModule,
> +  buildGo127Module,

#537108 is now in `master`
