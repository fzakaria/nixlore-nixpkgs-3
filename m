From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Sun, 15 Dec 2019 04:59:34 +0000
Message-ID: <75210.rc357953698@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc357691157@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc357691157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r357953698
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -0,0 +1,155 @@
> [...]
> +  meta = {
> +    description = "Kotatogram – experimental Telegram Desktop fork";
> +    longDescription = ''
> +      Unofficial desktop client for the Telegram messenger, based on Telegram Desktop.
> +    '';
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    homepage = https://github.com/kotatogram/kotatogram-desktop;

Fixed
