From: "monsieurp" <monsieurp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux-xpanes: init at 4.1.0
Date: Mon, 29 Apr 2019 14:38:44 +0000
Message-ID: <60390.rc279392410@nixpkgs.nixlore.dev>
In-Reply-To: <60390.rc279332505@nixpkgs.nixlore.dev>
References: <60390@nixpkgs.nixlore.dev> <60390.rc279332505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60390#discussion_r279392410
X-GitHub-Login: monsieurp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-xpanes/default.nix b/pkgs/tools/misc/tmux-xpanes/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tmux-xpanes";
> +  version = "4.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "greymd";
> +    repo = "${pname}";
> +    rev = "v${version}";

fixed!
