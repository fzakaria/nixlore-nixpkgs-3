From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jnettop: patch (from Debian) to use 64bit counters for transfer totals.
Date: Mon, 10 Jul 2017 17:56:29 +0000
Message-ID: <27283.rc126492816@nixpkgs.nixlore.dev>
In-Reply-To: <27283.rc126465184@nixpkgs.nixlore.dev>
References: <27283@nixpkgs.nixlore.dev> <27283.rc126465184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27283#discussion_r126492816
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/jnettop/0001-Use-64-bit-integers-for-byte-totals-support-bigger-u.patch b/pkgs/tools/networking/jnettop/0001-Use-64-bit-integers-for-byte-totals-support-bigger-u.patch
> @@ -0,0 +1,104 @@
> +From: Ari Pollak <aripollak@gmail.com>

Unfortunately `sources.debian.net` is not stable because it only covers currently released versions in Debian releases. I'm generally using a tag in Debian's git web interface if the packaging is done in a git repo. For this packages, that isn't the case and we have no other nice source for that patch, so we'll go with `sources.debian.net` here. Thanks! :+1:
