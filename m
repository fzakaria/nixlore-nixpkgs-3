From: "xrvdg" <xrvdg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris: fix "addEnvHooks: command not found" (#33820)
Date: Sun, 14 Jan 2018 11:23:16 +0000
Message-ID: <33838.rc161394373@nixpkgs.nixlore.dev>
In-Reply-To: <33838.rc161385878@nixpkgs.nixlore.dev>
References: <33838@nixpkgs.nixlore.dev> <33838.rc161385878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33838#discussion_r161394373
X-GitHub-Login: xrvdg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
> @@ -35,6 +36,7 @@
>    '';
>  
>    installPhase = ''

Do you mean I won't need the ```installPhase``` or just the ```export``` line?
