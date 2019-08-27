From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-managers/xterm: Disable by default
Date: Tue, 27 Aug 2019 09:27:22 +0000
Message-ID: <67355.c525220164@nixpkgs.nixlore.dev>
In-Reply-To: <67355@nixpkgs.nixlore.dev>
References: <67355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67355#issuecomment-525220164
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it that xterm in some cases is the value of services.xserver.desktopManager.default even when there's other sessions?

That is one of the problems, yes.

It's also completely unusable as a desktop-manager so having it enabled by default serves absolutely no purpose.
If you want to use it for some debugging it's just a one-liner config change away to enable it.
