From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rewrite chroot-user.rb in C/C++
Date: Sat, 01 Oct 2016 15:35:33 +0000
Message-ID: <19047.c250918610@nixpkgs.nixlore.dev>
In-Reply-To: <19047@nixpkgs.nixlore.dev>
References: <19047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19047#issuecomment-250918610
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have another suggestion: the Go programming language.

Bear in mind that I'm generally not a super big fan of Go (in fact, while I use Go extensively at work, I generally use Haskell for my personal projects); however, I think that a higher level, simple (in terms of specification) language would be conducive to maintenance and further development. The binaries should be pretty small, and the closure should be pretty small, too.

I might give that a go (no pun intended) and see what we think.
