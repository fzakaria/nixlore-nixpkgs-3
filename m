From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: init at 5.0.0
Date: Sat, 13 Jul 2019 23:40:59 +0000
Message-ID: <56893.c511161321@nixpkgs.nixlore.dev>
In-Reply-To: <56893@nixpkgs.nixlore.dev>
References: <56893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56893#issuecomment-511161321
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this even belong here?

I've seen some **very** domain specific software packaged and accepted in NixOS. I don't see any reason this can't be included.

> Upstream has released Version 5.0.0

I would suggest you update this PR to init at 5.0.0

> does something need to be done about `aarch64-linux` and `x86_64-darwin`?

`aarch64-linux` won't evaluate by the bot because it uses non-free java, so unless you have reason to believe it won't work just ignore that. `x86_64-darwin` is marked as failure so you could either fix that, or adjust your platforms to exclude it.
