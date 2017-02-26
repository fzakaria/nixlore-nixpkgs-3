From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add elastic beat shippers
Date: Sun, 26 Feb 2017 20:59:13 +0000
Message-ID: <23227.rc103116450@nixpkgs.nixlore.dev>
In-Reply-To: <23227.patch.10239a084f2e@nixpkgs.nixlore.dev>
References: <23227@nixpkgs.nixlore.dev> <23227.patch.10239a084f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23227#discussion_r103116450
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/logging/packetbeat/default.nix b/pkgs/misc/logging/packetbeat/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +      Think of it like a distributed real-time Wireshark with a lot more analytics features.
> +      The Packetbeat shippers sniff the traffic between your application processes, parse on the fly protocols like HTTP, MySQL, PostgreSQL, Redis or Thrift and correlate the messages into transactions.
> +    '';
> +    homepage = https://www.elastic.co/products/beats;
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = [ stdenv.lib.maintainers.fadenb ];
> +    platforms = stdenv.lib.platforms.all;

Only `"linux-x86_64"` is supported.
