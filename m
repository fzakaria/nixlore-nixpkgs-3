From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] restya-board: 0.6 -> 0.6.7
Date: Sun, 22 Dec 2019 15:14:04 +0000
Message-ID: <74888.rc360711521@nixpkgs.nixlore.dev>
In-Reply-To: <74888.patch.1788aebccca0@nixpkgs.nixlore.dev>
References: <74888@nixpkgs.nixlore.dev> <74888.patch.1788aebccca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74888#discussion_r360711521
X-GitHub-Login: aanderse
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

Is there a link we can include here?
