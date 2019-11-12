From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split gettext into multiple packages
Date: Tue, 12 Nov 2019 18:08:07 +0000
Message-ID: <73288.c553020250@nixpkgs.nixlore.dev>
In-Reply-To: <73288@nixpkgs.nixlore.dev>
References: <73288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73288#issuecomment-553020250
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would add the binaries from `gettext-runtime` should probably be in another output too. I doubt most things besides `gettext-tools` need that.

Also, and super long term, it would be great to build `glibc` *without* `libintl` so we can have the same division of labor with musl, glibc, darwin, and other unixes.
