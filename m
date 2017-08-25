From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some `lib` helpers
Date: Fri, 25 Aug 2017 22:47:51 +0000
Message-ID: <28574.c325050604@nixpkgs.nixlore.dev>
In-Reply-To: <28574@nixpkgs.nixlore.dev>
References: <28574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28574#issuecomment-325050604
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, fair enough, missed that it was `join deepSeq` 😄 no opinion on that one either, although even in Haskell it would appear to fall short of the [Fairbarin threshold](https://mail.haskell.org/pipermail/libraries/2012-February/017548.html) for me, if not for the `ViewPatterns` use case.
