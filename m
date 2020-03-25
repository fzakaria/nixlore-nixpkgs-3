From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Wed, 25 Mar 2020 14:40:50 +0000
Message-ID: <82939.rc397907699@nixpkgs.nixlore.dev>
In-Reply-To: <82939.rc397901696@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.rc397901696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r397907699
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
> @@ -1,61 +1,142 @@
> [...]
>    '';
>  
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      homepage = https://www.linphone.org/;
>      description = "Open source SIP phone for voice/video calls and instant messaging";
> -    license = licenses.gpl2Plus;
> +    license = licenses.gpl3;

GPLv3 according to this: https://gitlab.linphone.org/BC/public/linphone-desktop#license and this: https://gitlab.linphone.org/BC/public/linphone-desktop/blob/master/LICENSE.txt
