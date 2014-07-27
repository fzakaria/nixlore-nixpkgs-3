From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quassel build is broken
Date: Sun, 27 Jul 2014 06:50:39 +0000
Message-ID: <3385.c50257403@nixpkgs.nixlore.dev>
In-Reply-To: <3385@nixpkgs.nixlore.dev>
References: <3385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3385#issuecomment-50257403
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

P.S. I can't reproduce the issue fixed by the original commit, so I'm not really sure how to fix this. Either the wrapping is not needed at all `if not client`, or `bin/quassel` should be wrapped instead.
