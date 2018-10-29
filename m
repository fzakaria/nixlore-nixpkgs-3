From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rstudio qt error
Date: Mon, 29 Oct 2018 18:05:15 +0000
Message-ID: <48826.c434017488@nixpkgs.nixlore.dev>
In-Reply-To: <48826@nixpkgs.nixlore.dev>
References: <48826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48826#issuecomment-434017488
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, I was obviously wrong with this idea, sorry! I fixed this in some packages where a component was missing and could be added manually into `QT_PLUGIN_PATH`, I guess I'm missing something here as your expression works perfectly fine for me.

Does `rstudio` itself work, when invoking `./result/bin/rstudio` from `nix-build -A rstudio`?
