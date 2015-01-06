From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add radeontop: monitor utilization of AMD Radeon GPUs
Date: Tue, 06 Jan 2015 20:24:50 +0000
Message-ID: <5540.c68927593@nixpkgs.nixlore.dev>
In-Reply-To: <5540@nixpkgs.nixlore.dev>
References: <5540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5540#issuecomment-68927593
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nckx, just saw this pull request. Unaware of your work I managed to sneak in another pull request (#5560) for radeontop, which got merged into master, sorry about that. Our packages seem rather equivalent but your's uses the smarter idea of simply using the make flag `PREFIX=$(out)` while mine uses an unnecessarily complex patch `install-paths.patch`. Perhaps you could cancel this pull request and make this simplification in the existing package instead? If you don't have the time, I'd be happy to do so myself.
