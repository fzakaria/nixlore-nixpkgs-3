From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: upgrade to latest release
Date: Wed, 29 Jul 2020 15:32:25 +0000
Message-ID: <78449.c665735931@nixpkgs.nixlore.dev>
In-Reply-To: <78449@nixpkgs.nixlore.dev>
References: <78449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-665735931
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I eventually found the culprits using lots of `strace`ing and the rust parts build sucessfully now. I haven't been able to build the whole program to test their correctness yet however.

How would I go about wrapping it in case I encounter something like this in the future? Can I even touch the part which prints the file errors?
