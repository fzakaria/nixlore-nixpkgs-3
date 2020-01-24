From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Fri, 24 Jan 2020 21:10:02 +0000
Message-ID: <75210.rc370843228@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc370843012@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc370843012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r370843228
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  meta = {
> +    description = "Kotatogram – experimental Telegram Desktop fork";
> +    longDescription = ''
> +      Unofficial desktop client for the Telegram messenger, based on Telegram Desktop.
> +      It contains some useful (or purely cosmetic) features, but they could be unstable. A detailed list is available here: https://kotatogram.github.io/changes
> +    '';
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;

issue seems to be an upstream issue:
```
/build/source/test/view/set_symmetric_difference.cpp:324:1: internal compiler error: in output_constructor_regular_field, at varasm.c:5207
  324 | }
      | ^
```
