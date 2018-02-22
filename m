From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patchwork
Date: Thu, 22 Feb 2018 14:45:47 +0000
Message-ID: <35334.rc169979136@nixpkgs.nixlore.dev>
In-Reply-To: <35334.rc169965609@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev> <35334.rc169965609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334#discussion_r169979136
X-GitHub-Login: zimbatm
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

I'm quite sure he's OK with it. The only reason not to include it is that a new yarn2nix nix emerged that is even more powerful: https://github.com/Profpatsch/yarn2nix
