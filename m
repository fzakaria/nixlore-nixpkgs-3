From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-managers/xterm: Disable by default
Date: Fri, 23 Aug 2019 16:37:20 +0000
Message-ID: <67355.c524381825@nixpkgs.nixlore.dev>
In-Reply-To: <67355@nixpkgs.nixlore.dev>
References: <67355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67355#issuecomment-524381825
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it that `xterm` in some cases is the value of `services.xserver.desktopManager.default` even when there's other sessions?
