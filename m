From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hoogle itself cannot be built using `ghcWithHoogle`
Date: Thu, 04 Jun 2020 11:53:58 +0000
Message-ID: <41279.c638800917@nixpkgs.nixlore.dev>
In-Reply-To: <41279@nixpkgs.nixlore.dev>
References: <41279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41279#issuecomment-638800917
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still fails with 2 ghc 865 and 8101
```
[63/142] CHANGES... 0.01shoogle: hseToItem failed, Add mode = embed support
CallStack (from HasCallStack):
  error, called at src/Input/Haddock.hs:79:47 in hoogle-5.0.17.15-3bxjovPpTuzE6sb4ft3I3A:Input.Haddock
```
