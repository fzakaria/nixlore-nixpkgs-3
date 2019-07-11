From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: init at 0.4.0
Date: Thu, 11 Jul 2019 10:51:22 +0000
Message-ID: <62267.rc302481122@nixpkgs.nixlore.dev>
In-Reply-To: <62267.rc302475962@nixpkgs.nixlore.dev>
References: <62267@nixpkgs.nixlore.dev> <62267.rc302475962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62267#discussion_r302481122
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoSha256 = "0yx5sanblalh5q06cn0mrf5bc5518y1awmvyi5yhh55cz6bg6h1m";
> +
> +  meta = with stdenv.lib; {
> +    description = "An RPKI Validator written in Rust";
> +    homepage = "https://github.com/NLnetLabs/routinator";
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers."0x4A6F" ];
> +    platforms = platforms.all;

@aanderse Done.
