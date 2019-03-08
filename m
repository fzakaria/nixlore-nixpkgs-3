From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unit: add service unit and update package
Date: Fri, 08 Mar 2019 14:49:25 +0000
Message-ID: <56423.rc263802253@nixpkgs.nixlore.dev>
In-Reply-To: <56423@nixpkgs.nixlore.dev>
References: <56423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56423#discussion_r263802253
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -339,6 +339,7 @@
>        rss2email = 312;
>        cockroachdb = 313;
>        zoneminder = 314;
> +      unit = 315;

No need to allocate static uid/gid's, you can just omit it and it will work too.
