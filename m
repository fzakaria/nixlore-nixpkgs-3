From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: create default group if not overridden
Date: Wed, 14 Aug 2019 09:20:52 +0000
Message-ID: <65566.c521170522@nixpkgs.nixlore.dev>
In-Reply-To: <65566@nixpkgs.nixlore.dev>
References: <65566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65566#issuecomment-521170522
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your use case - but that still isn't how a system-level module is supposed to be used. The "proper" way would be using something like home-manager to configure it for your user only.

There is of course no harm doing what you do if you're the only person using that machine.
