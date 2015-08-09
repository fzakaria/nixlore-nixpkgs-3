From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: init at 0.C
Date: Sun, 09 Aug 2015 12:33:10 +0000
Message-ID: <9177.c129175080@nixpkgs.nixlore.dev>
In-Reply-To: <9177@nixpkgs.nixlore.dev>
References: <9177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9177#issuecomment-129175080
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PREFIX=$out` does not get expanded correctly if I use `makeFlags`. How do I expand `$out` before it gets passed to `make`?

P.S. `PREFIX=$$out` does not work either.
