From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MATE: no screen lock after suspend
Date: Sun, 01 Mar 2020 14:01:15 +0000
Message-ID: <81434.c593100688@nixpkgs.nixlore.dev>
In-Reply-To: <81434@nixpkgs.nixlore.dev>
References: <81434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81434#issuecomment-593100688
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant: https://ubuntu-mate.community/t/how-to-lock-screen-on-suspend/16836


> Anything in your journal on `display-manager.service`?

Nope. Nothing new is added to `journalctl -u display-manager.service -e ` after suspending.
