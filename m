From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xserver.displayManager does not correctly deprecate xserver.desktopManager and xserver.windowManager
Date: Sat, 25 Apr 2020 16:39:13 +0000
Message-ID: <86009.c619406674@nixpkgs.nixlore.dev>
In-Reply-To: <86009@nixpkgs.nixlore.dev>
References: <86009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86009#issuecomment-619406674
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could add empty check and suggest enabling some DM. But I wonder how did it work before without `services.xserver.windowManager.xmonad.enable = true`.
