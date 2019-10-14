From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pppd: init
Date: Mon, 14 Oct 2019 08:29:32 +0000
Message-ID: <71105.rc334371100@nixpkgs.nixlore.dev>
In-Reply-To: <71105.patch.c5c5baf5afbd@nixpkgs.nixlore.dev>
References: <71105@nixpkgs.nixlore.dev> <71105.patch.c5c5baf5afbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71105#discussion_r334371100
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1439,6 +1439,12 @@
>      githubId = 245394;
>      name = "Hannu Hartikainen";
>    };
> +  danderson = {

The addition to `maintainer-list.nix` should be in a separate commit titled `maintainers: add danderson`
