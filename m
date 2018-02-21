From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmon: init at 16g
Date: Wed, 21 Feb 2018 14:29:26 +0000
Message-ID: <33285.rc169653271@nixpkgs.nixlore.dev>
In-Reply-To: <33285.rc168918886@nixpkgs.nixlore.dev>
References: <33285@nixpkgs.nixlore.dev> <33285.rc168918886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33285#discussion_r169653271
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nmon/builder.sh b/pkgs/os-specific/linux/nmon/builder.sh
> @@ -0,0 +1,11 @@
> +source $stdenv/setup

this is nice for understanding, but there should be a warning sign or something: https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv.xml#L90
