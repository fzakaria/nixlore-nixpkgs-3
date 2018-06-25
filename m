From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init targetcli and dependencies for lio iscsi target management
Date: Mon, 25 Jun 2018 09:26:18 +0000
Message-ID: <42543.rc197731762@nixpkgs.nixlore.dev>
In-Reply-To: <42543.rc197697763@nixpkgs.nixlore.dev>
References: <42543@nixpkgs.nixlore.dev> <42543.rc197697763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42543#discussion_r197731762
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/targetcli/default.nix b/pkgs/os-specific/linux/targetcli/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, python, fetchFromGitHub }:

Ok, should be fine now.
