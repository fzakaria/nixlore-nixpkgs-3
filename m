From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package collisions
Date: Fri, 25 Dec 2015 22:47:17 +0000
Message-ID: <9080.c167265797@nixpkgs.nixlore.dev>
In-Reply-To: <9080@nixpkgs.nixlore.dev>
References: <9080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9080#issuecomment-167265797
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's another solution: package priorities.

e.g. use `(lowPrio util-linux)` instead of plain `util-linux`
