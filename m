From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Palemoon 28.3.0 (from binary tarball)
Date: Sun, 30 Dec 2018 15:52:52 +0000
Message-ID: <52728.c450569377@nixpkgs.nixlore.dev>
In-Reply-To: <52728@nixpkgs.nixlore.dev>
References: <52728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52728#issuecomment-450569377
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe try `autoPatchelfHook` since I don't see the binary being patched anywhere in the derivation?

Also why the `orig` output?
