From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patchwork
Date: Thu, 22 Feb 2018 14:38:24 +0000
Message-ID: <35334.rc169976063@nixpkgs.nixlore.dev>
In-Reply-To: <35334.rc169965609@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev> <35334.rc169965609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334#discussion_r169976063
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/patchwork/default.nix b/pkgs/applications/networking/instant-messengers/patchwork/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  nodejs = nodejs-8_x;
> +
> +  yarn2nix = (import (fetchFromGitHub {
> +    owner = "moretea";
> +    repo = "yarn2nix";
> +    rev = "d6e05a521bd92b2647bb7e853363d234f21b2cfd";
> +    sha256 = "1nvpii9p41vrb6zvr8rqcvmycrl6lnzzaif85qj1aavizncgb4wy";
> +  }) {

Just need to find a good location for it... I'll start working on a separate PR. Just hope @moretea is OK with it.
