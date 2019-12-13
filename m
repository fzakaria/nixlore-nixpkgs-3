From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Fri, 13 Dec 2019 15:13:04 +0000
Message-ID: <75210.rc357691157@nixpkgs.nixlore.dev>
In-Reply-To: <75210.patch.b00cb91c9886@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.patch.b00cb91c9886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r357691157
X-GitHub-Login: primeos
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

Probably makes sense to use the following website: https://kotatogram.github.io/

I wasn't aware of Kotatogram and what the differences are. Unfortunately the GitHub repo seems so miss a link to the homepage which makes it difficult to find...
