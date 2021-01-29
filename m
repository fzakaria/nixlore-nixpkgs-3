From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc can't be built on darwin
Date: Fri, 29 Jan 2021 18:12:43 +0000
Message-ID: <18048.c769964730@nixpkgs.nixlore.dev>
In-Reply-To: <18048@nixpkgs.nixlore.dev>
References: <18048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18048#issuecomment-769964730
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native compilation of glibc is not supported:
```
configure: error: 
*** The GNU C library is currently unavailable for this platform.
*** If you are interested in seeing glibc on this platform visit
*** the "How to submit a new port" in the wiki:
***   https://sourceware.org/glibc/wiki/#Development
*** and join the community!
```
