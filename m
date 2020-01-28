From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages: 4.19 -> 5.4
Date: Tue, 28 Jan 2020 22:08:05 +0000
Message-ID: <78713.c579481531@nixpkgs.nixlore.dev>
In-Reply-To: <78713@nixpkgs.nixlore.dev>
References: <78713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78713#issuecomment-579481531
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 
> Just wanted to point out 5.4 behaves weird when using VRFs (just run the test from #78476 with `linuxPackages_5_4`). 

If this is the same thing that @WilliButz showed me in Munich then you should probably file an upstream kernel issue about it.

Besides that I am also in favor of upgrading to this kernel as it has been working flawlessly on my systems for a while now.
