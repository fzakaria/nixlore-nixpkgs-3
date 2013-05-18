From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: libgcc_s.so.1 must be installed for pthread_cancel to work
Date: Sat, 18 May 2013 12:47:39 +0000
Message-ID: <542.c18100472@nixpkgs.nixlore.dev>
In-Reply-To: <542@nixpkgs.nixlore.dev>
References: <542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542#issuecomment-18100472
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, May 18, 2013 at 05:46:56AM -0700, Vladimír Čunát wrote:

> Hmm, but ${stdenv.gcc.gcc}/lib is added to RPATH, and patchelf is disabled.

Then I don't know. Are you sure you look at the right elf?
