From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] tree-wide: /var/run -> /run [WIP]
Date: Thu, 04 Oct 2018 18:06:27 +0000
Message-ID: <47856.rc222772820@nixpkgs.nixlore.dev>
In-Reply-To: <47856.patch.69ae262a02d2@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev> <47856.patch.69ae262a02d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856#discussion_r222772820
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm/run-dir.patch b/pkgs/applications/display-managers/lightdm/run-dir.patch
> @@ -6,7 +6,7 @@ index 16b80f7..b3af435 100644
>   #guest-account-script=guest-account
>   #logind-check-graphical=false
>   #log-directory=/var/log/lightdm
> --#run-directory=/var/run/lightdm
> +-#run-directory=/run/lightdm
>  +run-directory=/run/lightdm

I already did this
https://github.com/NixOS/nixpkgs/blob/34a94e3b75ed59ee83c22394d5976933bd3c48ab/pkgs/applications/display-managers/lightdm/run-dir.patch#L10
