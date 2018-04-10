From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: init at 1.3.0
Date: Tue, 10 Apr 2018 07:13:45 +0000
Message-ID: <38658.rc180316675@nixpkgs.nixlore.dev>
In-Reply-To: <38658.patch.e729255db958@nixpkgs.nixlore.dev>
References: <38658@nixpkgs.nixlore.dev> <38658.patch.e729255db958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38658#discussion_r180316675
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/dnsdist/default.nix b/pkgs/servers/dns/dnsdist/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "DNS Loadbalancer";
> +    homepage = "https://dnsdist.org";
> +    license = licenses.gpl2;

Do you want to maintain this? https://nixos.wiki/wiki/Nixpkgs#Becoming_a_Nixpkgs_maintainer
