From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wayfire: init at 0.6.0
Date: Tue, 02 Jun 2020 01:39:08 +0000
Message-ID: <86606.c637216435@nixpkgs.nixlore.dev>
In-Reply-To: <86606@nixpkgs.nixlore.dev>
References: <86606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86606#issuecomment-637216435
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being slow with this.

> Huh, on running this standalone I lost the icons on wcm. Maybe `wrapGAppsHook` is necessary?

I tried adding that to both wf-shell and wcm, but still no icons. Any other ideas? Did it work in your PR?

> Also: We should look at adding some facility for launching `dbus` to the package. Otherwise things like the gnome pinentry won't work.

Good idea. I’ll have a look at the sway wrapper and see what goodies we can steal.
