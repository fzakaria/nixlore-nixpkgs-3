From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] nixos/libinput: apply options to all device types
Date: Fri, 22 Nov 2019 07:58:08 +0000
Message-ID: <73785.c557430818@nixpkgs.nixlore.dev>
In-Reply-To: <73785@nixpkgs.nixlore.dev>
References: <73785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73785#issuecomment-557430818
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, and that should be fixed on master as well (has it already been merged to master?).

If you look at the commit is says it has been cherry-picked.

Though what is confusing to me is that I tested the commit  functioning, and `llibinput list-devices` still lists my touchpad etc.
