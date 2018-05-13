From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel ist stuck, hydra eval fails (too many heap sections)
Date: Sun, 13 May 2018 20:16:43 +0000
Message-ID: <40456.c388653043@nixpkgs.nixlore.dev>
In-Reply-To: <40456@nixpkgs.nixlore.dev>
References: <40456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40456#issuecomment-388653043
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's hope that we can somehow fix it by giving it more memory. Do you know where to find these
`MAXHINCR or MAX_HEAP_SECTS` settings ? I guess they're somewhere deep down in nix. Couldn't find anything in the docs or in the nix or hydra code.
