From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Benchmark NixOS configurations against CIS guidelines
Date: Sat, 19 Dec 2015 11:54:31 +0000
Message-ID: <11790.c165978844@nixpkgs.nixlore.dev>
In-Reply-To: <11790@nixpkgs.nixlore.dev>
References: <11790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11790#issuecomment-165978844
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are probably not going to build stuff on secure systems, rather just
copy closure.

V sob., 19. dec. 2015 8:05 dop. je oseba Vladimír Čunát <
notifications@github.com> napisala:

> Some of the "tests" will be problematic – example found by quick skim: _1.1.4
> Set noexec option for /tmp Partition_ – I believe that would break
> building of many packages in the default configuration (that uses /tmp/
> to build in), but such things can be sacrificed in secure systems...
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/11790#issuecomment-165956087.
