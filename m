From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] nixos/initrd-network: always run postCommands
Date: Wed, 04 Mar 2020 19:44:00 +0000
Message-ID: <81744.c594788500@nixpkgs.nixlore.dev>
In-Reply-To: <81744@nixpkgs.nixlore.dev>
References: <81744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81744#issuecomment-594788500
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One could write code to `boot.initrd.preLVMCommands` and it will always be executed after networks is up or failed.

That would not really be intuitive, as you would now have to know the order in which things are executed in the initrd. :neutral_face:
