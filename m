From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris won't find libgmp when linking compiled binaries
Date: Tue, 20 Oct 2015 02:32:27 +0000
Message-ID: <10450.c149408308@nixpkgs.nixlore.dev>
In-Reply-To: <10450@nixpkgs.nixlore.dev>
References: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450#issuecomment-149408308
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There used to be a wrapper which set `NIX_CFLAGS_COMPILE`. It looked a bit like this:

https://github.com/idris-hackers/idrispkgs/blob/master/idris_plain/wrapper.nix#L9
