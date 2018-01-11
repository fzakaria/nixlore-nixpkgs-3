From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on ARM platforms
Date: Thu, 11 Jan 2018 09:11:54 +0000
Message-ID: <33353.c356872180@nixpkgs.nixlore.dev>
In-Reply-To: <33353@nixpkgs.nixlore.dev>
References: <33353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33353#issuecomment-356872180
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: GHC is working great now on `armv7l-linux`... if you are willing to use `ghc802`, that is. `ghc822` appears to be broken upstream on that platform (see my edit to the original issue above for details).

@peti, how would you feel about making `ghc802` the default on `armv7l-linux`? It might be some time before the issue is fixed upstream, and it would be nice if people could do some Haskell development on `armv7l-linux` in the meantime without needing a platform-specific override in their local configuration every time.

In any case, getting to this point has taken quite a bit more time than I expected (`armv7l-linux` Haskell builds are slow, even on decent hardware), so I will not be able to jump right into the `aarch64-linux` work right away. I will try to revisit it here and there in the coming weeks, but if someone else wants to take the baton from here, please feel free!
