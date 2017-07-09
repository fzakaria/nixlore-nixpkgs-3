From: "hectorj" <hectorj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zipkin-server: init at 1.28.1
Date: Sun, 09 Jul 2017 16:16:38 +0000
Message-ID: <27257.rc126309005@nixpkgs.nixlore.dev>
In-Reply-To: <27257.rc126303253@nixpkgs.nixlore.dev>
References: <27257@nixpkgs.nixlore.dev> <27257.rc126303253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27257#discussion_r126309005
X-GitHub-Login: hectorj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11556,6 +11556,8 @@ with pkgs;
>    zabbix20 = callPackage ../servers/monitoring/zabbix/2.0.nix { };
>    zabbix22 = callPackage ../servers/monitoring/zabbix/2.2.nix { };
>  
> +  zipkin = callPackage ../servers/monitoring/zipkin { };

oops, just saw your comments after I went with `zipkin-server`. Reverting then
