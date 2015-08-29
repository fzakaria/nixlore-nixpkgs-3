From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: fix shebang lines for portability
Date: Sat, 29 Aug 2015 17:40:58 +0000
Message-ID: <9509.c136016744@nixpkgs.nixlore.dev>
In-Reply-To: <9509@nixpkgs.nixlore.dev>
References: <9509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9509#issuecomment-136016744
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that the scripts assumes /bin/sh is bash, but that's not a good assumption to make. Hence make the bash dependency explicit.
