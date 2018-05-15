From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Tue, 15 May 2018 23:53:12 +0000
Message-ID: <40556.c389350520@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556#issuecomment-389350520
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@euantorano you can use `substituteInPlace` in `postPatch` to replace the path in those tests with a binary without `/bin` it: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/text/a2ps/default.nix#L26
