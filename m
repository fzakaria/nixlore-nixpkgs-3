From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System switching overwrites user-set autorepeat
Date: Mon, 25 Jan 2016 13:56:14 +0000
Message-ID: <9364.c174515683@nixpkgs.nixlore.dev>
In-Reply-To: <9364@nixpkgs.nixlore.dev>
References: <9364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9364#issuecomment-174515683
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work well.

Hm, autorepeat is always enabled, right? So do we need an `enable` option at all? It will just fall back to implicit X11 defaults then, which is hella implicit. We could leave that out and just set it to the X11 defaults.
