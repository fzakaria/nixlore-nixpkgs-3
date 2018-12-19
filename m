From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] [WIP] deepin: updates, new packages and fixes
Date: Wed, 19 Dec 2018 03:02:59 +0000
Message-ID: <52403.rc242778768@nixpkgs.nixlore.dev>
In-Reply-To: <52403.rc242599872@nixpkgs.nixlore.dev>
References: <52403@nixpkgs.nixlore.dev> <52403.rc242599872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52403#discussion_r242778768
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/setup-hook.sh b/pkgs/desktops/deepin/setup-hook.sh
> @@ -0,0 +1,33 @@
> +# Helper functions for deepin packaging

There are plenty of binaries (and other files) that are hardcoded like that on DDE. It is going to give some work to have all of them fixed for NixOS.
