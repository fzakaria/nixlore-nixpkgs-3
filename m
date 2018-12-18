From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] [WIP] deepin: updates, new packages and fixes
Date: Tue, 18 Dec 2018 16:09:04 +0000
Message-ID: <52403.rc242599872@nixpkgs.nixlore.dev>
In-Reply-To: <52403.patch.23d0456860a5@nixpkgs.nixlore.dev>
References: <52403@nixpkgs.nixlore.dev> <52403.patch.23d0456860a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52403#discussion_r242599872
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/setup-hook.sh b/pkgs/desktops/deepin/setup-hook.sh
> @@ -0,0 +1,33 @@
> +# Helper functions for deepin packaging

Maybe we should tell Deepin about a thing called `PATH`? :rofl: 
Stuff like hardcoding `/bin/ls` shouldn't be needed.
