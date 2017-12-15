From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nuke openstack (again)
Date: Fri, 15 Dec 2017 07:25:24 +0000
Message-ID: <32637.rc157136964@nixpkgs.nixlore.dev>
In-Reply-To: <32637.rc157088994@nixpkgs.nixlore.dev>
References: <32637@nixpkgs.nixlore.dev> <32637.rc157088994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32637#discussion_r157136964
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -281,8 +281,8 @@
>        stanchion = 262;
>        riak-cs = 263;
>        infinoted = 264;
> -      keystone = 265;
> -      glance = 266;
> +      # keystone = 265; # unused
> +      # glance = 266; #unused

Oh, i thought it was for showing that there are still `unused` numbers from old packages in this sections which are up for grabs. i can keep 2 empty lines instead

EDIT: i re-checked and it seems that a couple of obsolete entries simply have a remark when the package was removed
