From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonsh: source NixOS environment
Date: Mon, 04 May 2020 08:12:44 +0000
Message-ID: <84330.c623322898@nixpkgs.nixlore.dev>
In-Reply-To: <84330@nixpkgs.nixlore.dev>
References: <84330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84330#issuecomment-623322898
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> :warning: Note that even with that change, setting `users.users.<name?>.shell` to `xonsh` for my user **prevents me from successfully logging into GNOME 3 from GDM** (and maybe prevents any graphical login - didn't test with other login managers or DEs / WMs, yet). But at least I get a usable xonsh shell in text mode (virtual terminal accessible with Ctrl-Alt-F1 etc.), which I didn't get without this change. (Without the change, xonsh _would_ start on login, but would be nearly unusable as almost all external commands would have to be invoked through their absolute path, because they wouldn't be on `$PATH`.)

Tried it on `nixos-unstable` now and it works fine with GNOME 3. :tada:

Dunno what was up when I tried it on release-19.09
