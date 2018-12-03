From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: backport parallel-make on macOS?
Date: Mon, 03 Dec 2018 20:23:12 +0000
Message-ID: <51251.c443856718@nixpkgs.nixlore.dev>
In-Reply-To: <51251@nixpkgs.nixlore.dev>
References: <51251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51251#issuecomment-443856718
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The answer the question asked by this issue is "no", as that the patch to turn off subsecond timestamps on Darwin builds of gnumake just landed (#51408).
