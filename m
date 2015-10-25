From: "zhou13" <zhou13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Sun, 25 Oct 2015 18:15:15 +0000
Message-ID: <10597.c150949859@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-150949859
X-GitHub-Login: zhou13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think this should be supported.  That is inconvenient.  Whenever I want to use packages such as `bash`, I do not need to `nix-shell -p bash`.

Maybe hard code the path `~/.nix-profile/lib/python2.7/site-packages/` into python 2.7 would solve this problem?  Is there any reason not doing this as the user explicitly says `nix-env -i`?
