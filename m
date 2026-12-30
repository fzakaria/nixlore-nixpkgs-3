From: "abanksss" <abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/freshrss: add Apache and OIDC support
Date: Wed, 30 Dec 2026 04:54:19 +0000
Message-ID: <595963.rc5094448357@nixpkgs.nixlore.dev>
In-Reply-To: <595963.rc4811649499@nixpkgs.nixlore.dev>
References: <595963@nixpkgs.nixlore.dev> <595963.rc4811649499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963#discussion_r5094448357
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230045419.6gvqVdCqtNvA2KolVo4CqWW0QmZ1w__QCryWLggmbt8@z>

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -169,19 +171,22 @@ in
>        type = types.enum [
>          "nginx"
>          "caddy"
> +        "httpd"

Added both tests and confirmed they pass locally.
