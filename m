From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapQtAppsHook: wrap binaries in libexec
Date: Wed, 17 Jul 2019 19:50:42 +0000
Message-ID: <64720.rc304612102@nixpkgs.nixlore.dev>
In-Reply-To: <64720.rc304611927@nixpkgs.nixlore.dev>
References: <64720@nixpkgs.nixlore.dev> <64720.rc304611927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64720#discussion_r304612102
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
> @@ -86,8 +82,6 @@ wrapQtAppsHook() {
>  
>          find "$targetDir" -executable -print0 | while IFS= read -r -d '' file
>          do
> -            isQtApp "$file" || continue

Was just about to submit that
