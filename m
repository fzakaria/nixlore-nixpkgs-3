From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Sat, 13 Jul 2019 12:46:33 +0000
Message-ID: <64703.rc303204193@nixpkgs.nixlore.dev>
In-Reply-To: <64703.r261540263@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev> <64703.r261540263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#discussion_r303204193
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -340,6 +340,7 @@
>        cockroachdb = 313;
>        zoneminder = 314;
>        paperless = 315;
> +      chronograf = 316;

Please do not use a static id unless absolutely required.
