From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc/cups/drivers: add brother mfcl3770cdw
Date: Fri, 15 Feb 2019 23:35:10 +0000
Message-ID: <55531.rc257424879@nixpkgs.nixlore.dev>
In-Reply-To: <55531.patch.64b2dc8039d3@nixpkgs.nixlore.dev>
References: <55531@nixpkgs.nixlore.dev> <55531.patch.64b2dc8039d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55531#discussion_r257424879
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
> @@ -0,0 +1,88 @@
> +{ pkgsi686Linux

That's probably not ideal; see later suggestion.
