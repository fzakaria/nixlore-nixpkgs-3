From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build binutils on OS X
Date: Sat, 03 May 2014 05:58:24 +0000
Message-ID: <2477.c42097313@nixpkgs.nixlore.dev>
In-Reply-To: <2477@nixpkgs.nixlore.dev>
References: <2477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2477#issuecomment-42097313
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was caused by a misconfiguration in `config.nix` leading a catastrophic breakdown, since binutils shouldn't have been built on darwin at all.
