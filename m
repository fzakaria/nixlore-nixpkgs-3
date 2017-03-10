From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initial commit of Google's packetdrill
Date: Fri, 10 Mar 2017 00:39:40 +0000
Message-ID: <23679.rc105306957@nixpkgs.nixlore.dev>
In-Reply-To: <23679.patch.fd3a47f91e07@nixpkgs.nixlore.dev>
References: <23679@nixpkgs.nixlore.dev> <23679.patch.fd3a47f91e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23679#discussion_r105306957
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/packetdrill/default.nix b/pkgs/tools/networking/packetdrill/default.nix
> @@ -0,0 +1,25 @@
> +{ pkgs ? import <nixpkgs> {} }:

Please do not pass the entire package set; specify inputs as parameters.
