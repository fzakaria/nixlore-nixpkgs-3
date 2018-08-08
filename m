From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Wed, 08 Aug 2018 19:40:10 +0000
Message-ID: <44632.rc208709223@nixpkgs.nixlore.dev>
In-Reply-To: <44632.rc208705675@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev> <44632.rc208705675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#discussion_r208709223
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
> @@ -0,0 +1,29 @@
> +{ newScope, crossLibcStdenv }: let

I prefer this way just for the shorter file paths. Also top-level is starting to get crowded.
