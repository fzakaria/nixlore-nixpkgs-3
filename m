From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change occurrences of gcc to the more general cc
Date: Sun, 21 Dec 2014 16:46:51 +0000
Message-ID: <5392.c67776228@nixpkgs.nixlore.dev>
In-Reply-To: <5392@nixpkgs.nixlore.dev>
References: <5392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5392#issuecomment-67776228
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @jwiegley So, POSIX specifies [c99](http://pubs.opengroup.org/onlinepubs/9699919799/utilities/c99.html), a c compiler with the familiar command line interface supporting the 1999 standard. How about we call the attribute `gc11`, a c compiler with the familiar command line interface supporting GNU C and c11? Or is that too convoluted?
