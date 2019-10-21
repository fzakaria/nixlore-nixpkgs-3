From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightlocker: broken on second lock activation with systemd 243
Date: Mon, 21 Oct 2019 14:34:57 +0000
Message-ID: <69399.c544543605@nixpkgs.nixlore.dev>
In-Reply-To: <69399@nixpkgs.nixlore.dev>
References: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399#issuecomment-544543605
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @worldofpeace Yes we should backport this. Can you make a PR to: [NixOS/systemd@`nixos-v243` (commits)](https://github.com/NixOS/systemd/commits/nixos-v243) ?
> 
> Absolutely +1 . Though do you recommend waiting until it's accepted upstream?
> 
> **Edit**: opened [NixOS/systemd#33](https://github.com/NixOS/systemd/pull/33)

The fixes seem simple enough and should be fine, since you already tested them.
