From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 18:15:53 +0000
Message-ID: <64319.rc300765277@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc300562503@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc300562503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300765277
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5159,6 +5159,11 @@
>      github = "ThomasMader";
>      name = "Thomas Mader";
>    };
> +  thomasjm = {

Oh yeah, I was thinking uppercase comes first but that's not how this file works. Fixed.
