From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add TLAPS and TLA+ Toolbox
Date: Sun, 08 Apr 2018 10:41:08 +0000
Message-ID: <38589.rc179943317@nixpkgs.nixlore.dev>
In-Reply-To: <38589@nixpkgs.nixlore.dev>
References: <38589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38589#discussion_r179943317
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/tlaplus/tla-toolbox.desktop b/pkgs/applications/science/logic/tlaplus/tla-toolbox.desktop
> @@ -0,0 +1,9 @@
> [...]
> +Type=Application
> +Exec=tla-toolbox
> +Icon=tla-toolbox
> +Comment=IDE for TLA+
> +Terminal=false
> +Name=TLA Toolbox
> +Categories=Application;Development;
> +StartupWMClass=TLA+ Toolbox

For desktop items we usually use this: 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/default.nix#L37
