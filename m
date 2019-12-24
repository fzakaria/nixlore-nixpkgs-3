From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knock: init at 0.7.8
Date: Tue, 24 Dec 2019 23:43:28 +0000
Message-ID: <74793.rc361232709@nixpkgs.nixlore.dev>
In-Reply-To: <74793.patch.165d36ceba2c@nixpkgs.nixlore.dev>
References: <74793@nixpkgs.nixlore.dev> <74793.patch.165d36ceba2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74793#discussion_r361232709
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/knock/default.nix b/pkgs/tools/security/knock/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    longDescription = ''
> +      This is a port-knocking server/client. Port-knocking is a method where a
> +      server can sniff one of its interfaces for a special "knock" sequence of
> +      port-hits. When detected, it will run a specified event bound to that
> +      port knock sequence. These port-hits need not be on open ports, since we
> +      use libpcap to sniff the raw interface traffic.
> +    '';
> +    homepage = "http://www.zeroflux.org/projects/knock";

Has HTTPS support
