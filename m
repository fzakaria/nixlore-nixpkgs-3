From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove runtime dependency on gcc from ghc
Date: Tue, 12 Feb 2013 15:15:09 +0000
Message-ID: <311.c13436831@nixpkgs.nixlore.dev>
In-Reply-To: <311@nixpkgs.nixlore.dev>
References: <311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311#issuecomment-13436831
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to reduce the size of its closure (gcc is 75 MB, you may not immediately update ghc after a stdenv-updates merge, etc), but it's not really a big deal either way. I'm fine if you want to close this as WONTFIX.
