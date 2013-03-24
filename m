From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Sun, 24 Mar 2013 11:15:12 +0000
Message-ID: <386.c15354818@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15354818
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Mar 24, 2013 at 04:11:54AM -0700, Vladimír Čunát wrote:

> That's not possible as gdbm **depends** on perl, not the other way. Perl has only stdenv and fetchurl as dependencies (but is also contained in stdenv).

Ah, then perl may just happen to detect gdbm in /usr and try to use it, as some
impurity.
