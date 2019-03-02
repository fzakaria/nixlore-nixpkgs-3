From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ping: init 0.6.0
Date: Sat, 02 Mar 2019 08:38:57 +0000
Message-ID: <56428.rc261819416@nixpkgs.nixlore.dev>
In-Reply-To: <56428.rc260582277@nixpkgs.nixlore.dev>
References: <56428@nixpkgs.nixlore.dev> <56428.rc260582277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56428#discussion_r261819416
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9016,6 +9016,8 @@ in
>  
>    phantomjs2 = libsForQt5.callPackage ../development/tools/phantomjs2 { };
>  
> +  ping = callPackages ../development/web/ping { };

> Exclamation here confused me.

well, I was maybe a bit too enthusiastic that we found an agreement :smile:

I had no idea about granite, but it makes sense yes. And the idea of the flag to default to not needing their desktop seems convenient too. Thanks for the details.
