From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: fix gpg path in notmuch-config.c
Date: Thu, 06 Aug 2015 20:41:30 +0000
Message-ID: <9057.c128502069@nixpkgs.nixlore.dev>
In-Reply-To: <9057@nixpkgs.nixlore.dev>
References: <9057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9057#issuecomment-128502069
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that, ideally, the binaries' package and the emacs package
should be two separate packages with the latter dependent on the former
(the same way `pyhonPackages.notmuch` works right now).
