From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-mk: init at 1.6.0
Date: Fri, 14 Dec 2018 21:53:19 +0000
Message-ID: <52112.rc241901904@nixpkgs.nixlore.dev>
In-Reply-To: <52112.patch.648c983db650@nixpkgs.nixlore.dev>
References: <52112@nixpkgs.nixlore.dev> <52112.patch.648c983db650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52112#discussion_r241901904
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1417,6 +1417,11 @@
>      github = "ericevenchick";
>      name = "Eric Evenchick";
>    };
> +  eyjhb = {

Hmm I think this should be moved to below `exi`
