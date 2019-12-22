From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] restya-board: 0.6 -> 0.6.7
Date: Sun, 22 Dec 2019 17:40:08 +0000
Message-ID: <74888.rc360719247@nixpkgs.nixlore.dev>
In-Reply-To: <74888.rc360711521@nixpkgs.nixlore.dev>
References: <74888@nixpkgs.nixlore.dev> <74888.rc360711521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74888#discussion_r360719247
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/restya-board/default.nix b/pkgs/servers/web-apps/restya-board/default.nix
> @@ -1,46 +1,52 @@
> [...]
> +    cp -r ${board-apps}/r_togetherjs $out/client/apps
>    '';
> 
>    meta = with stdenv.lib; {
>      description = "Web-based kanban board";
> +    longDescription = ''
> +      An open Source Trello-like Kanban-Board based on the Restya platform.
> +      Please note: When updating this software, you have to run the database

I added a link to the upgrade instructions of version 0.6.7, but I fear they are not really much descriptive.
