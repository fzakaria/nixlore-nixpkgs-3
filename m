From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde: add kdoctools to default environment
Date: Sun, 23 Sep 2018 18:39:35 +0000
Message-ID: <47205.rc219707535@nixpkgs.nixlore.dev>
In-Reply-To: <47205.rc219690666@nixpkgs.nixlore.dev>
References: <47205@nixpkgs.nixlore.dev> <47205.rc219690666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47205#discussion_r219707535
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -141,7 +142,7 @@ in
>  
>            plasma-desktop
>            plasma-workspace
> -          plasma-workspace-wallpapers
> +          # plasma-workspace-wallpapers

Ooops- that was meant for another commit.
