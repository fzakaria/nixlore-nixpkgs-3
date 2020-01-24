From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xfce: use sessionPackages
Date: Fri, 24 Jan 2020 16:06:07 +0000
Message-ID: <78421.c578193020@nixpkgs.nixlore.dev>
In-Reply-To: <78421@nixpkgs.nixlore.dev>
References: <78421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78421#issuecomment-578193020
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What problem does it solve?
> As a disadvantage: it becomes difficult to understand the boot sequence and so less hackable

It's simply the canonical way to do things. I'm not sure how it makes the boot sequence difficult, in the end the display manager will have a session file.
