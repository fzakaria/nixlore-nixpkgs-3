From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Port GHCJS to Haskell NG package set
Date: Sun, 18 Jan 2015 19:02:45 +0000
Message-ID: <5828.c70420614@nixpkgs.nixlore.dev>
In-Reply-To: <5828@nixpkgs.nixlore.dev>
References: <5828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5828#issuecomment-70420614
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no ghcjs support in NG yet. I created a package set, but the compiler itself doesn't build. The ghcjs expression was handwritten and needs to be ported to function without the wrapper. I can probably fix the ghcjs build; I don't think that would be hard. But I don't know much beyond that.

Cc: @cstrahan, who did most of the work in the existing ghcjs code.
