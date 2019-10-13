From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ripcord: init at 0.4.18
Date: Sun, 13 Oct 2019 03:48:50 +0000
Message-ID: <71066.rc334261543@nixpkgs.nixlore.dev>
In-Reply-To: <71066.rc334260371@nixpkgs.nixlore.dev>
References: <71066@nixpkgs.nixlore.dev> <71066.rc334260371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71066#discussion_r334261543
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mv $out/bin/${name} $out/bin/${pname}
> +    install -m 444 -D ${appimageContents}/Ripcord.desktop $out/share/applications/Ripcord.desktop
> +    install -m 444 -D ${appimageContents}/Ripcord_Icon.png $out/share/icons/hicolor/512x512/apps/Ripcord_Icon.png
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A desktop chat client for Discord and Slack";
> +    homepage = "https://cancel.fm/ripcord/";

The author has stated in Discord that it's "all rights reserved but redistribution without modifications is allowed (shareware)"
https://discordapp.com/channels/231664689694638081/231664689694638081/467792133319950337
