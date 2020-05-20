From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd: 3.3.20 -> 3.3.21, etcd_3_4: init at 3.4.8
Date: Wed, 20 May 2020 03:28:45 +0000
Message-ID: <88225.rc427721133@nixpkgs.nixlore.dev>
In-Reply-To: <88225.rc427719648@nixpkgs.nixlore.dev>
References: <88225@nixpkgs.nixlore.dev> <88225.rc427719648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88225#discussion_r427721133
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.4.nix b/pkgs/servers/etcd/3.4.nix
> @@ -0,0 +1,33 @@
> [...]
> +    install -Dm755 bin/* bin/functional/cmd/* -t $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "Distributed reliable key-value store for the most critical data of a distributed system";
> +    license = licenses.asl20;
> +    homepage = "https://etcd.io/";
> +    maintainers = with maintainers; [ offline ];

Added myself to both.
