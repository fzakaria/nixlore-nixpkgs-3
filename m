From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver: fix LUA_{PATH,CPATH}
Date: Fri, 05 Jul 2019 08:44:56 +0000
Message-ID: <64174.r258288460@nixpkgs.nixlore.dev>
In-Reply-To: <64174@nixpkgs.nixlore.dev>
References: <64174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64174#pullrequestreview-258288460
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

let's fix the original issue. A quickfix might be to use a lua.withPackages as a buildInput ?
