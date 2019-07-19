From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/httpd: module cleanup
Date: Fri, 19 Jul 2019 19:27:19 +0000
Message-ID: <64151.rc305494887@nixpkgs.nixlore.dev>
In-Reply-To: <64151.patch.9b970d07f384@nixpkgs.nixlore.dev>
References: <64151@nixpkgs.nixlore.dev> <64151.patch.9b970d07f384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64151#discussion_r305494887
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -672,7 +671,7 @@ in
>  
>          wantedBy = [ "multi-user.target" ];
>          wants = [ "keys.target" ];
> -        after = [ "network.target" "fs.target" "postgresql.service" "keys.target" ];

Let's put this into the change log and then merge.
