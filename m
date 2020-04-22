From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dropbox: new module
Date: Wed, 22 Apr 2020 02:05:13 +0000
Message-ID: <85699.c617503430@nixpkgs.nixlore.dev>
In-Reply-To: <85699@nixpkgs.nixlore.dev>
References: <85699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85699#issuecomment-617503430
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   The systemd units would be different for dropbox and for maestral.

Sure.

> Maybe a solution is to let the package install the unit, and the module
> would use it.

That's definitely an option, but you would still have to augment it if you want to activate it globally so you still need to handle the different units.
