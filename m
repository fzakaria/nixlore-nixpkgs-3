From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Unstable and 16.09 Release Channel Not Updating
Date: Thu, 22 Dec 2016 11:55:05 +0000
Message-ID: <21145.c268784949@nixpkgs.nixlore.dev>
In-Reply-To: <21145@nixpkgs.nixlore.dev>
References: <21145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21145#issuecomment-268784949
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had to backport to go patch to go_bootstrap, which was having trouble after a mass rebuild. Now, some tests aren't completing fast enough: https://hydra.nixos.org/build/45276404/nixlog/1
