From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kbuild incompatible with "nix-shell -p qt5.full"
Date: Wed, 01 Mar 2017 18:22:17 +0000
Message-ID: <22945.c283424640@nixpkgs.nixlore.dev>
In-Reply-To: <22945@nixpkgs.nixlore.dev>
References: <22945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22945#issuecomment-283424640
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, changing the qt package means the rebuild footprint is so large that there is already a ton of breakage. It's difficult to assess the effect of the change through "nox-review wip ...". I need a Hydra... (but last time I tried to set it up it failed). Bootstrapping is hard.
