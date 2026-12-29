From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] openssh: clean up and move to by-name
Date: Tue, 29 Dec 2026 22:40:10 +0000
Message-ID: <608718.rc5091961483@nixpkgs.nixlore.dev>
In-Reply-To: <608718.rc5091292681@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev> <608718.rc5091292681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#discussion_r5091961483
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229224010.ZH52ybAGLqajeGR0DEwA5HLpr7APmcGoLBcNxpCw8WI@z>

> diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
> @@ -29,7 +29,7 @@
>    pkg-config,
>    pam,
>    libredirect,
> -  etcDir ? null,
> +  etcDir ? "/etc/ssh",
>    withKerberos ? false,
>    withLdns ? false,

Added with a warning on `withLdns`
