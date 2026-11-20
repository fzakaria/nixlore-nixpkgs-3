From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p2poolv2: init at 0.18.0
Date: Fri, 20 Nov 2026 16:19:41 +0000
Message-ID: <586845.rc4644851725@nixpkgs.nixlore.dev>
In-Reply-To: <586845.patch.a3f6e7041084@nixpkgs.nixlore.dev>
References: <586845@nixpkgs.nixlore.dev> <586845.patch.a3f6e7041084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586845#discussion_r4644851725
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120161941.pARYum-ogGt9ZBEWpCx0izXqd4cJgWNO4q6_pV70IpM@z>

> diff --git a/pkgs/by-name/p2/p2poolv2/package.nix b/pkgs/by-name/p2/p2poolv2/package.nix
> @@ -0,0 +1,50 @@
> +{
> +  pkgs,

Rather than taking `pkgs` as an argument, all dependencies referenced through `pkgs` should be explicit arguments.
