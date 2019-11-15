From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] lorri: init at unstable-2019-10-30 (backport)
Date: Fri, 15 Nov 2019 13:47:31 +0000
Message-ID: <73451.c554364497@nixpkgs.nixlore.dev>
In-Reply-To: <73451@nixpkgs.nixlore.dev>
References: <73451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73451#issuecomment-554364497
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with dropping the test.

It's trivial to port, and if we want to advertise lorris usability on the current stable release, we should ensure it works there - even if this means a little bit more backporting work.

The cherry-picks missed the `-x` aswell, so I `cherry-pick -x`-ed again and while doing so, ported the test to perl aswell. PTAL.
