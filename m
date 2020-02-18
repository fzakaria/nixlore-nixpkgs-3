From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Tue, 18 Feb 2020 07:57:30 +0000
Message-ID: <80402.rc380506989@nixpkgs.nixlore.dev>
In-Reply-To: <80402.rc380481207@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.rc380481207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r380506989
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    export APPIMAGE_SILENT_INSTALL=1
> +    cd $APPDIR
> +    exec ./AppRun "$@"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Desktop chat client for Slack and Discord";
> +    homepage = https://cancel.fm/ripcord/;

https://github.com/NixOS/rfcs/pull/45
