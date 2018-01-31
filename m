From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Wed, 31 Jan 2018 22:14:11 +0000
Message-ID: <34387.c362089000@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362089000
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nit while looking at this: shouldn't most of buildInputs should instead be nativeBuildInputs?

Probably, but I don't know enough about sage to be sure and didn't bother to check manually.

> FWIW I think failure is "right"

I agree, xcolor shouldn't be in the sandbox.

> _Hopefully_ this is just a really unexpected change on master between PR
and merge…

I just successfully repeated the build from the same commit hydra was building from (57b01b) so unfortunately it seems more complicated than that.
