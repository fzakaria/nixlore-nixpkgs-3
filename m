From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] nixos/initrd-network: always run postCommands
Date: Wed, 11 Mar 2020 20:05:39 +0000
Message-ID: <81744.c597840885@nixpkgs.nixlore.dev>
In-Reply-To: <81744@nixpkgs.nixlore.dev>
References: <81744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81744#issuecomment-597840885
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't it make postCommands useless because it starts duplicating boot.initrd.preLVMCommands

I generally agree with you, but this is a backport PR with a bugfix and I don't think we should delay this backport (of already reviewed code) because of that.

It's IMHO better to fix this on master first :)
