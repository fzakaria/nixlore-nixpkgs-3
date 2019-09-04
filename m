From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Wed, 04 Sep 2019 18:06:50 +0000
Message-ID: <67942.rc320899404@nixpkgs.nixlore.dev>
In-Reply-To: <67942@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r320899404
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
> @@ -151,12 +151,6 @@ in
>  
>      system.build.binsh = pkgs.bashInteractive;
>  
> -    # Set session variables in the shell as well. This is usually
> -    # unnecessary, but it allows changes to session variables to take
> -    # effect without restarting the session (e.g. by opening a new
> -    # terminal instead of logging out of X11).

Do not we want this any more? Or is it not possible to implement it?
