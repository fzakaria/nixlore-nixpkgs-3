From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a way to customize the xdg-user-dirs
Date: Thu, 22 Aug 2019 09:22:40 +0000
Message-ID: <33282.c523824805@nixpkgs.nixlore.dev>
In-Reply-To: <33282@nixpkgs.nixlore.dev>
References: <33282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-523824805
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild switch --upgrade` will not be enough. `xdg-user-dirs` relies on `/etc/xdg/autostart` to run so you need to re-login for it to be triggered.
