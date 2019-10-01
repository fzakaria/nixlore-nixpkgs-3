From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.09 + lightdm + home-manager cannot log in
Date: Tue, 01 Oct 2019 02:43:19 +0000
Message-ID: <70142.c536835266@nixpkgs.nixlore.dev>
In-Reply-To: <70142@nixpkgs.nixlore.dev>
References: <70142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70142#issuecomment-536835266
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> home manager controlled xsession

I believe we've disabled xterm in 19.09 in some manner, so perhaps try enabling `services.xserver.desktopManager.xterm.enable`. IIRC home-manager was somehow relying on that.
