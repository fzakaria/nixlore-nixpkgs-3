From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masscan: init at 2016-11-03
Date: Mon, 06 Feb 2017 03:40:20 +0000
Message-ID: <22438.rc99513593@nixpkgs.nixlore.dev>
In-Reply-To: <22438.patch.2e1ccaa31954@nixpkgs.nixlore.dev>
References: <22438@nixpkgs.nixlore.dev> <22438.patch.2e1ccaa31954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22438#discussion_r99513593
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir -p $out/share/man/man8
> +    mkdir -p $out/share/{doc,licenses}/masscan
> +    mkdir -p $out/etc/masscan
> +
> +    cp data/exclude.conf $out/etc/masscan
> +    cp -t $out/share/doc/masscan doc/algorithm.js doc/howto-afl.md doc/bot.hml
> +	  cp doc/masscan.8 $out/share/man/man8/masscan.8
> +	  cp LICENSE $out/share/licenses/masscan/LICENSE

There is a minor indentation issue here, but looks good to me other than this.
