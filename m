From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak_cs: added authv4 support and fixed advanced.conf
Date: Tue, 28 Feb 2017 23:33:48 +0000
Message-ID: <23293.rc103578257@nixpkgs.nixlore.dev>
In-Reply-To: <23293.patch.970fa91b86c2@nixpkgs.nixlore.dev>
References: <23293@nixpkgs.nixlore.dev> <23293.patch.970fa91b86c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23293#discussion_r103578257
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/riak-cs.nix b/nixos/modules/services/databases/riak-cs.nix
> @@ -110,13 +118,6 @@ in
>          '';
>        };
>  
> -      extraAdvancedConfig = mkOption {

Is this option no longer required? Do you already cover all options in `riak-cs/advanced.config`?
