From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: add darwin support
Date: Tue, 11 Oct 2016 23:15:19 +0000
Message-ID: <19402.c253074648@nixpkgs.nixlore.dev>
In-Reply-To: <19402@nixpkgs.nixlore.dev>
References: <19402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19402#issuecomment-253074648
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 It's working for me, even with an almost empty environment (`env -i HOME=$HOME result/bin/vagrant --help` works). Do you mind pasting the output of `env VAGRANT_DEBUG_LAUNCHER=1 result/bin/vagrant --help`? (Warning: that thing will print out all of your current env vars along with its own debug info.)
