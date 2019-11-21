From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorman: init at 0.1.0
Date: Thu, 21 Nov 2019 19:30:48 +0000
Message-ID: <73852.rc349277174@nixpkgs.nixlore.dev>
In-Reply-To: <73852.patch.6d553ded9390@nixpkgs.nixlore.dev>
References: <73852@nixpkgs.nixlore.dev> <73852.patch.6d553ded9390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73852#discussion_r349277174
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tensorman/default.nix b/pkgs/tools/misc/tensorman/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +   owner = "pop-os";
> +   repo = "tensorman";
> +   rev = version;
> +   sha256 = "0ywb53snvymmwh10hm6whckz7dwmpqa4rxiggd24y178jdfrm2ns";
> + };
> +
> + buildInputs = [ pkgconfig openssl ];
> + cargoSha256 = "1gh5w6zzrvjk60bqaf355fagijy723rvmqjh4laksd96pmzdfwn9";

I think there is still a space of indentation missing
