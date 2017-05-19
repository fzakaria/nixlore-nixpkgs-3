From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to run an XFCE desktop in vncserver on NixOS?
Date: Fri, 19 May 2017 13:24:18 +0000
Message-ID: <25824.c302701702@nixpkgs.nixlore.dev>
In-Reply-To: <25824@nixpkgs.nixlore.dev>
References: <25824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25824#issuecomment-302701702
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to use `startxfce4` or `xfce4-session` instead of `xfdesktop`, not sure about this one though.

For installing the rest of the software, you may want to take inspiration from [the list of software installed by the xfce module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/xfce.nix#L83-L121).
