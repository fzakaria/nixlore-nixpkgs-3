From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfautohint: 1.7 -> 1.8.1
Date: Mon, 01 Jan 2018 21:20:23 +0000
Message-ID: <33294.rc159163902@nixpkgs.nixlore.dev>
In-Reply-To: <33294@nixpkgs.nixlore.dev>
References: <33294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33294#discussion_r159163902
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttfautohint/qt510.patch b/pkgs/tools/misc/ttfautohint/qt510.patch
> @@ -0,0 +1,11 @@
> +--- a/configure	2017-12-29 01:10:59.201970193 +0100
> ++++ b/configure	2017-12-29 01:10:40.161330131 +0100

It's unfortunate that this patches `configure` rather than `configure.ac` from which the former was generated.
