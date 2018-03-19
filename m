From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: allow alternate compression methods
Date: Mon, 19 Mar 2018 14:07:14 +0000
Message-ID: <37288.rc175446108@nixpkgs.nixlore.dev>
In-Reply-To: <37288.patch.3c9e579d1ebd@nixpkgs.nixlore.dev>
References: <37288@nixpkgs.nixlore.dev> <37288.patch.3c9e579d1ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37288#discussion_r175446108
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
> @@ -1,5 +1,4 @@
>  source $stdenv/setup
> -set -x

Why?
