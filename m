From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: make time-sync.target block until initial adjustment with all NTP daemons
Date: Fri, 13 Sep 2019 18:27:47 +0000
Message-ID: <51338.c531343420@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338#issuecomment-531343420
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This branch has now been rebased on top of master and should build cleanly; the CockroachDB test has been rewritten in this PR, but once the details are sorted out, I will likely move that to *another* PR to be merged after this.
