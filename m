From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-pdf: init at 3.0.1
Date: Tue, 29 Sep 2020 03:48:29 +0000
Message-ID: <82270.rc496361360@nixpkgs.nixlore.dev>
In-Reply-To: <82270.r498044311@nixpkgs.nixlore.dev>
References: <82270@nixpkgs.nixlore.dev> <82270.r498044311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82270#discussion_r496361360
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups-pdf/default.nix b/pkgs/misc/cups-pdf/default.nix
> @@ -0,0 +1,64 @@
> +{ stdenv, fetchurl, cups, ghostscript }:

Does it make more sense to put this under misc/cups/drivers?
