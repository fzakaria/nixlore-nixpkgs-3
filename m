From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add elastic beat shippers
Date: Sun, 26 Feb 2017 20:58:52 +0000
Message-ID: <23227.rc103116439@nixpkgs.nixlore.dev>
In-Reply-To: <23227.patch.a0d087b6fe8c@nixpkgs.nixlore.dev>
References: <23227@nixpkgs.nixlore.dev> <23227.patch.a0d087b6fe8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23227#discussion_r103116439
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/logging/filebeat/default.nix b/pkgs/misc/logging/filebeat/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Lightweight shipper for logfiles";
> +    homepage = https://www.elastic.co/products/beats;
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = [ stdenv.lib.maintainers.fadenb ];
> +    platforms = stdenv.lib.platforms.all;

Only `"linux-x86_64"` is supported.
