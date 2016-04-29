From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cide fails execute
Date: Fri, 29 Apr 2016 17:08:35 +0000
Message-ID: <13553.c215816091@nixpkgs.nixlore.dev>
In-Reply-To: <13553@nixpkgs.nixlore.dev>
References: <13553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13553#issuecomment-215816091
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran in to a very similar problem with `sup`, and if I run `nix-shell p bundler` and then inside that, run my package, it works. But without it, I get the same bundler error.
