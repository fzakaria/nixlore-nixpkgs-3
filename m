From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Mon, 09 Feb 2015 09:57:05 +0000
Message-ID: <6227.c73482723@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73482723
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens, based on what empirical data do you assert that "the fix is generally simple"?

I don't believe that generalization is valid, because the fix for `handsy` (https://github.com/utdemir/handsy/commit/8bb651a88d42e740b16d9bf5ab77fc4f6f32ddad), for example, certainly doesn't strike me as "simple".

EDIT: Also, please note that the problems we've had with `handsy` are completely unrelated to https://github.com/NixOS/nixpkgs/issues/1424. Even if we had a patched `glibc` that doesn't depend on `/bin/sh`, we'd stil have run into trouble with `handsy`.
