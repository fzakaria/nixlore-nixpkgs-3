From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda and Idris fail to build due to zlib version change
Date: Sat, 09 Jan 2016 19:15:05 +0000
Message-ID: <12254.c170271321@nixpkgs.nixlore.dev>
In-Reply-To: <12254@nixpkgs.nixlore.dev>
References: <12254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12254#issuecomment-170271321
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks for checking. I'm able to building everything in my package set (> 2000 packages) except for these two, which both failure during `cabal configure` by complaining that the version of `zlib` they depend on is not available. Knowing that it works for you, I'll track it down further here.

And forgive me for asking a question I could have answered myself. I'll setup an Ubuntu VM to answer these questions locally before bothering to create a bug next time.
