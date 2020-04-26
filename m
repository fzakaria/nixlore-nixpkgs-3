From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sun, 26 Apr 2020 18:43:49 +0000
Message-ID: <85955.c619603661@nixpkgs.nixlore.dev>
In-Reply-To: <85955@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#issuecomment-619603661
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested it on a VM, and most of the settings work, except the panel layout.
> Also, when it asks for the user's password, it asks it 5 to 10 times.
> There are optional dependencies, but as I'm still not great at packaging, I decided to not bother with them.

When it asks for  user password, is it trying to get elevated privileges to modify the system?
That as much should be prevented on NixOS.
