From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Sun, 08 Feb 2015 13:03:13 +0000
Message-ID: <6227.c73409904@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73409904
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Providing `/bin/sh` and `/usr/bin/env` in NixOS, but only `/bin/sh` in build environments is inconsistent and is bound to confuse users. It certainly confuses me! A consistent state can be reached either by (a) adding `/usr/bin/env` to the build environment or by (b) removing `/bin/sh` from the build environment, but the current state of affairs is counter-intuitive and inconsistent.
