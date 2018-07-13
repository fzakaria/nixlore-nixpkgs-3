From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lightdm-gtk-greeter: svg icon support
Date: Fri, 13 Jul 2018 05:32:03 +0000
Message-ID: <43421.c404730097@nixpkgs.nixlore.dev>
In-Reply-To: <43421@nixpkgs.nixlore.dev>
References: <43421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43421#issuecomment-404730097
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, here is a pull request with another solution, which might be better if it's merged: [#42562](https://github.com/NixOS/nixpkgs/pull/42562)

But, for example, Plasma still uses this same workaround: [plasma5.nix](https://github.com/NixOS/nixpkgs/blob/9bbb84f622e8c421419e6ca9949a5b55e25c4be8/nixos/modules/services/x11/desktop-managers/plasma5.nix#L186)
And xfce: [xfce.nix](https://github.com/NixOS/nixpkgs/blob/9bbb84f622e8c421419e6ca9949a5b55e25c4be8/nixos/modules/services/x11/desktop-managers/xfce.nix#L109)
