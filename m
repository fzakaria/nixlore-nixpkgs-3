From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maestral: 0.4.2 -> 0.6.1
Date: Wed, 04 Mar 2020 12:23:49 +0000
Message-ID: <75417.rc387632041@nixpkgs.nixlore.dev>
In-Reply-To: <75417.rc355854261@nixpkgs.nixlore.dev>
References: <75417@nixpkgs.nixlore.dev> <75417.rc355854261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75417#discussion_r387632041
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/maestral/default.nix b/pkgs/applications/networking/maestral/default.nix
> @@ -1,24 +1,38 @@
> [...]
> +    requests
> +    u-msgpack-python
> +    watchdog
>    ] ++ lib.optionals stdenv.isLinux [
> -    sdnotify systemd
> -  ] ++ lib.optional withGui pyqt5);
> +    sdnotify
> +    systemd

Why?
