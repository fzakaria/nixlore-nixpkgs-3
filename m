From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist-electron: 1.19 -> 1.20
Date: Thu, 02 Apr 2020 19:48:00 +0000
Message-ID: <84119.rc402569703@nixpkgs.nixlore.dev>
In-Reply-To: <84119.patch.65d1579faa99@nixpkgs.nixlore.dev>
References: <84119@nixpkgs.nixlore.dev> <84119.patch.65d1579faa99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84119#discussion_r402569703
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
> @@ -4,18 +4,18 @@
> [...]
> +    sha256 = "0w885xqy1304cp6b0jll5lvm6b1zd1ciqjl97d2hkdi8c9gv3bqx";
>    };
>  
>    desktopItem = makeDesktopItem {
>      name = "Todoist";
>      exec = "todoist";
>      desktopName = "Todoist";
> -    categories = "Utility;Productivity";

Is this category not appropriate?
