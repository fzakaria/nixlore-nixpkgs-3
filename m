From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeal does not work
Date: Fri, 06 Jan 2017 19:25:50 +0000
Message-ID: <20368.c270983741@nixpkgs.nixlore.dev>
In-Reply-To: <20368@nixpkgs.nixlore.dev>
References: <20368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20368#issuecomment-270983741
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's ok. Install qt5ct (`nix-env -iA nixos.qt5ct`), run it to configure the theme you are using and then `export QT_QPA_PLATFORMTHEME=qt5ct` just before running zeal from your terminal.
