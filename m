From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwinwrap: init at 4
Date: Mon, 25 Sep 2017 03:14:06 +0000
Message-ID: <29761.rc140682343@nixpkgs.nixlore.dev>
In-Reply-To: <29761.rc140681776@nixpkgs.nixlore.dev>
References: <29761@nixpkgs.nixlore.dev> <29761.rc140681776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29761#discussion_r140682343
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xwinwrap/default.nix b/pkgs/tools/X11/xwinwrap/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +      Seeing no-one picking it up, I decided to give it a bit of polish last
> +      weekend by fixing the above problems and also add a few features. And here
> +      it is, in its new avatar “Shantz XWinWrap”.
> +    '';
> +    homepage = https://shantanugoel.com/2008/09/03/shantz-xwinwrap/;
> +    maintainers = with maintainers; [ infinisil ];
> +    platforms = platforms.linux;

Judging from http://bazaar.launchpad.net/~shantanu-goel/xwinwrap/devel/view/head:/xwinwrap.c, it seems to be free software under the [HPND license](https://opensource.org/licenses/HPND). There doesn't seem to be an entry for this in [lib/licenses.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix) though, so an entry should probably be added.
