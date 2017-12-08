From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to cross compile pkgs.gcc
Date: Fri, 08 Dec 2017 16:43:46 +0000
Message-ID: <25212.c350310734@nixpkgs.nixlore.dev>
In-Reply-To: <25212@nixpkgs.nixlore.dev>
References: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212#issuecomment-350310734
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
checking attr/xattr.h usability... no
checking attr/xattr.h presence... no
checking for attr/xattr.h... no

FATAL ERROR: attr/xattr.h does not exist.
```
I have also observed this on my branch rebased onto `master` (as of a few days ago).
