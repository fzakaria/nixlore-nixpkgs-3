From: "steven-a-wilson" <steven-a-wilson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.03 minimal fails fresh install (systemd-boot-builder)
Date: Sat, 07 Apr 2018 22:21:59 +0000
Message-ID: <38477.c379503282@nixpkgs.nixlore.dev>
In-Reply-To: <38477@nixpkgs.nixlore.dev>
References: <38477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38477#issuecomment-379503282
X-GitHub-Login: steven-a-wilson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw this as well, on an AsRock Z77 Extreme4. LSLeary's workaround was fine for me since I prefer to boot via rEFInd anyway. I was able to manually touch or cp another boot entry to the destination (per strace) without any error, so it doesn't seem that the firmware is preventing the creation of the variable.
