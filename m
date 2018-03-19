From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: allow alternate compression methods
Date: Mon, 19 Mar 2018 14:10:36 +0000
Message-ID: <37288.rc175447285@nixpkgs.nixlore.dev>
In-Reply-To: <37288.rc175446108@nixpkgs.nixlore.dev>
References: <37288@nixpkgs.nixlore.dev> <37288.rc175446108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37288#discussion_r175447285
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
> @@ -1,5 +1,4 @@
>  source $stdenv/setup
> -set -x

it was overly verbose, and i thought that this is typically only kept in when debugging things
