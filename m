From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.libffi fails in test suite
Date: Wed, 12 Feb 2020 19:24:56 +0000
Message-ID: <79863.c585374958@nixpkgs.nixlore.dev>
In-Reply-To: <79863@nixpkgs.nixlore.dev>
References: <79863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79863#issuecomment-585374958
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would autoreconfHook cause an invalid path to stty?

No idea tbh.... But the build was pretty weird before - I still don't exactly know why the addition was needed.

Does `expect` currently build fine on aarch64 without the autoreconfHook btw?
