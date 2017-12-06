From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Wed, 06 Dec 2017 23:04:32 +0000
Message-ID: <27688.c349804532@nixpkgs.nixlore.dev>
In-Reply-To: <27688@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#issuecomment-349804532
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is the intended usage but It works now.

Uhg. Let me think about it for a couple of days, maybe there's a better
way. Will test in the meantime.

Btw, e9c10a1f957d48d28cd1017722ec6a508094b0d4 introduces some EOL
whitespace in `testScript`.

Other than those two nitpicks I'm pretty happy about this patch set.
Finally, finally! we are going to have an almost sane networking module.
It's totally possible to port my old networking modularisation changes
on top of this, too. Yay! Thank you!
