From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv cannot be built with keepDebugInfo
Date: Fri, 26 Jun 2020 23:18:14 +0000
Message-ID: <64980.c650445948@nixpkgs.nixlore.dev>
In-Reply-To: <64980@nixpkgs.nixlore.dev>
References: <64980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64980#issuecomment-650445948
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still important to me.

Today I'm trying to debug a SEGV inside PAM as invoked during dlopen.  Most of the stack frames in `gdb` `bt` are in glibc.  An `enableDebugging`'d `glibc` would be helpful.
