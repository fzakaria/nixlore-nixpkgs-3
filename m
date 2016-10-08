From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxhkd-unstable: init at 2016-08-29
Date: Sat, 08 Oct 2016 13:10:21 +0000
Message-ID: <19350.rc82502301@nixpkgs.nixlore.dev>
In-Reply-To: <19350.rc82502283@nixpkgs.nixlore.dev>
References: <19350@nixpkgs.nixlore.dev> <19350.rc82502283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19350#discussion_r82502301
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sxhkd/git.nix b/pkgs/applications/window-managers/sxhkd/git.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  buildInputs = [ asciidoc libxcb xcbutil xcbutilkeysyms xcbutilwm ];
> +
> +  makeFlags = ''PREFIX=$(out)'';
> +
> +  meta = {
> +    description = "Simple X hotkey daemon (git version)";
> +    homepage = http://github.com/baskerville/sxhkd/;

Whoops, my tab crashed and I lost this comment - couldn't edit my previous review... :o
