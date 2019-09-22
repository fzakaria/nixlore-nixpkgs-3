From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bingrep: init at 0.7.0
Date: Sun, 22 Sep 2019 00:11:34 +0000
Message-ID: <69021.rc326878216@nixpkgs.nixlore.dev>
In-Reply-To: <69021.patch.7aba27ef6c68@nixpkgs.nixlore.dev>
References: <69021@nixpkgs.nixlore.dev> <69021.patch.7aba27ef6c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69021#discussion_r326878216
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/bingrep/default.nix b/pkgs/development/tools/analysis/bingrep/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "33d56a4b020c4a3c111294fe41c613d5e8e9c7af";
> +    sha256 = "0lg92wqknr584b44i5v4f97js56j89z7n8p2zpm8j1pfhjmgcigs";
> +  };
> +
> +  cargoSha256 = "1yxm7waldhilx7wh1ag79rkp8kypb9k1px4ynmzq11r72yl2p4m7";
> +
> +  meta = with stdenv.lib; {
> +    description = "Greps through binaries from various OSs and architectures, and colors them";

Please add a homepage attribute.
