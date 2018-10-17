From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-tool: --prefix instead of --set w/ DYLD_INSERT_LIBRARIES
Date: Wed, 17 Oct 2018 21:53:54 +0000
Message-ID: <48316.c430803150@nixpkgs.nixlore.dev>
In-Reply-To: <48316@nixpkgs.nixlore.dev>
References: <48316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48316#issuecomment-430803150
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't think of a good reason to do this instead of linking against sqlite properly, making the wrapper unnecessary.

I suspect there was a reason for it once upon a time. Since then Apple has moved all of the Security stuff into one huge Security repo. I'm hoping to get it to compile with the xcbuild stuff and provide a less hacky security-tool. Since 300ff965ae3e45548f62bc300059dbecb4a93e7b it's actually not used anywhere - but I'd really like to get a pure version working again.
