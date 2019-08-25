From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.defx-nvim: init at 2019-08-19
Date: Sun, 25 Aug 2019 22:02:28 +0000
Message-ID: <67160.c524667959@nixpkgs.nixlore.dev>
In-Reply-To: <67160@nixpkgs.nixlore.dev>
References: <67160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67160#issuecomment-524667959
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is the commit message saying `init at 1.0`? Is there an actual 1.0 release? Otherwise it should just  be `init at 2019-08-19`.

> Comparing my changes to similar plugin init PRs, I see I somehow got a lot more automatic changes applied to generated.nix
It looks like this just happened to be an unusually active week for vim plugin maintainers. Also for some reason `readline-vim` got reordered in `generated.nix`, not sure what's up with that. But it seems harmless.
