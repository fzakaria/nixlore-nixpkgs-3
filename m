From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add site.tmac to fix man page coloring
Date: Sun, 02 Jul 2017 20:12:35 +0000
Message-ID: <27061.rc125191363@nixpkgs.nixlore.dev>
In-Reply-To: <27061.patch.6eada39cbfa7@nixpkgs.nixlore.dev>
References: <27061@nixpkgs.nixlore.dev> <27061.patch.6eada39cbfa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27061#discussion_r125191363
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/groff/site.tmac b/pkgs/tools/text/groff/site.tmac
> @@ -0,0 +1,16 @@
> [...]
> +.    char \- \N'45'
> +.    char - \N'45'
> +.    char ' \N'39'
> +.    char \' \N'39'
> +.  \}
> +.
> +.  \" Shut off SGR by default (groff colors)
> +.  \" Require GROFF_SGR envvar defined to turn it on

Minor, but I'd just write out "environment variable" here.
