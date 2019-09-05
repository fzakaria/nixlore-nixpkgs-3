From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby_2_3: remove
Date: Thu, 05 Sep 2019 21:26:51 +0000
Message-ID: <68030.rc321490611@nixpkgs.nixlore.dev>
In-Reply-To: <68030.rc320847298@nixpkgs.nixlore.dev>
References: <68030@nixpkgs.nixlore.dev> <68030.rc320847298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68030#discussion_r321490611
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -303,8 +303,8 @@ mapAliases ({
>    rssglx = rss-glx; #added 2015-03-25
>    ruby_2_0_0 = throw "deprecated 2018-0213: use a newer version of ruby";
>    ruby_2_1_0 = throw "deprecated 2018-0213: use a newer version of ruby";
> -  ruby_2_2_9 = throw "deprecated 2018-0213: use ruby_2_2 instead";
> -  ruby_2_3_6 = throw "deprecated 2018-0213: use ruby_2_3 instead";

Yeah any removal should be added to this list. And at some point the list will be pruned. This is to allow users that upgrade to get a meaningful error message.
