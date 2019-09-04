From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.14.3 -> 1.15.3 (with revert of module systemd dependencies)
Date: Wed, 04 Sep 2019 20:31:51 +0000
Message-ID: <67563.c528074343@nixpkgs.nixlore.dev>
In-Reply-To: <67563@nixpkgs.nixlore.dev>
References: <67563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67563#issuecomment-528074343
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep I'm also in favor of doing this.  It will make startups more noisy for sure but at least it will work reliably. We can then slowly contemplate maybe introducing some of these ordering constraints again in some shape or another.
