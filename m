From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wire-desktop: refactor to add Darwin support
Date: Tue, 23 Jul 2019 20:03:56 +0000
Message-ID: <64931.rc306507564@nixpkgs.nixlore.dev>
In-Reply-To: <64931.rc306500327@nixpkgs.nixlore.dev>
References: <64931@nixpkgs.nixlore.dev> <64931.rc306500327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64931#discussion_r306507564
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
> @@ -1,103 +1,132 @@
> [...]
> +        * Timed messages and chats
> +        * Synced across your phone, desktop and tablet
> +    '';
> +    homepage = https://wire.com/;
> +    downloadPage = https://wire.com/download/;
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ toonn worldofpeace ];
> +    platforms = [ "x86_64-darwin" "x86_64-linux" ];

May have gotten messy with my commit message, do I need to stick to the `package: reason` convention for all of them?
