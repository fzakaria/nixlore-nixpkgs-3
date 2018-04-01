From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: only on Linux
Date: Sun, 01 Apr 2018 04:06:21 +0000
Message-ID: <38280.c377742222@nixpkgs.nixlore.dev>
In-Reply-To: <38280@nixpkgs.nixlore.dev>
References: <38280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38280#issuecomment-377742222
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so that's not trivial. Working, broken and unapplicable seem like a minimum of states a package could be in. Unfree seems like an axis on its own.

Ugh, I was looking in the wrong window. I do indeed have `allowBroken` on this machine. Thank you for your patience.

So, even if a better grand solution is needed, isn't nix a core enough use case that this special case should be fixed?
