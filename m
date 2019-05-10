From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] btpd: init at 0.16, add module
Date: Fri, 10 May 2019 01:39:53 +0000
Message-ID: <56279.rc282721922@nixpkgs.nixlore.dev>
In-Reply-To: <56279.rc282719612@nixpkgs.nixlore.dev>
References: <56279@nixpkgs.nixlore.dev> <56279.rc282719612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56279#discussion_r282721922
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -340,6 +340,7 @@
>        cockroachdb = 313;
>        zoneminder = 314;
>        paperless = 315;
> +      btpd = 316;

I'm not exactly sure what I'm supposed to do here. Should I not set a uid at all, set it to null, or something else?
