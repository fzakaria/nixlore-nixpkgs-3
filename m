From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Wed, 03 Oct 2018 13:52:44 +0000
Message-ID: <47697.c426645597@nixpkgs.nixlore.dev>
In-Reply-To: <47697@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#issuecomment-426645597
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I could revert that change as it is a bit out of scope, but I would prefer a well-tested rewrite, rewriting it in a way that makes it obvious it's an *alternative* step to `dd`. The last I know about unetbootin is that every time a user has trouble booting the usb installer, the first question is "was this made using unetbootin?" followed by "don't use unetbootin".
