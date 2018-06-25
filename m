From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-{8.2.2,8.4.2}: fixups mostly for 2-stage cross, musl
Date: Mon, 25 Jun 2018 17:02:51 +0000
Message-ID: <37598.c400023955@nixpkgs.nixlore.dev>
In-Reply-To: <37598@nixpkgs.nixlore.dev>
References: <37598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37598#issuecomment-400023955
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 any idea what the problem with 8.4.3 is? It builds (and seems to work when I manually invoke it on a trivial program), see https://github.com/NixOS/nixpkgs/pull/42455#issuecomment-399699844 for a bit more details.

Looks like the output doesn't have the right prefixes-- trying a quick fix that I don't expect to work but might do the trick... otherwise thoughts/suggestions are welcome :).
