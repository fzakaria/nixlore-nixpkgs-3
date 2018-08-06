From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Mon, 06 Aug 2018 17:04:21 +0000
Message-ID: <29441.c410778667@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#issuecomment-410778667
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> release notes

Done.

> The `path` is written as if an absolute path, bit this seems to be relative to the root *of the yubikey*.

That's correct, I agree that that part is pretty confusing, I doubted my own sanity when I was editing it. Which is why I'm of the opinion that this code was never actually used by anybody except the original author and I've spent way too much time trying not to break it.
