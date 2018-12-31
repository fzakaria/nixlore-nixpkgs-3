From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimUtils.buildVimPluginFrom2Nix throw error: infinite recursion encountered, at undefined position
Date: Mon, 31 Dec 2018 11:50:55 +0000
Message-ID: <43455.c450637163@nixpkgs.nixlore.dev>
In-Reply-To: <43455@nixpkgs.nixlore.dev>
References: <43455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43455#issuecomment-450637163
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some refactoring of the vim infrastructure recently and cannot reproduce the issue with `nix-repl` on current master. Please re-open if you can still reproduce on master (e.g. check out the nixpkgs repository, `cd` into it and replace `:l <nixpkgs>` with `:l .` or wait for the channels to update).
