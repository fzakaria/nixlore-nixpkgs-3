From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: fix shebang lines for portability
Date: Sat, 29 Aug 2015 18:12:46 +0000
Message-ID: <9509.c136021234@nixpkgs.nixlore.dev>
In-Reply-To: <9509@nixpkgs.nixlore.dev>
References: <9509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9509#issuecomment-136021234
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that is true. In practice, the installed scripts will have /bin/sh replaced with a full path to bash, so there really no problem. Still, it's nice to state accurately that bash is required. I suppose we could merge this to staging.
