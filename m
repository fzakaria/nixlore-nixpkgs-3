From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix build on darwin
Date: Sun, 16 Dec 2018 10:30:06 +0000
Message-ID: <52014.c447632144@nixpkgs.nixlore.dev>
In-Reply-To: <52014@nixpkgs.nixlore.dev>
References: <52014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52014#issuecomment-447632144
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this could have gone to master, given that it only rebuilds things that where broken in the first place. I also pushed a change to staging to avoid it as a dependency for a large tree of packages.
staging-next is probably more appropriate tho, then everything might be cached by the time it hits master.
