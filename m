From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Mon, 29 Sep 2014 08:33:34 +0000
Message-ID: <3661.c57130934@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-57130934
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I tell it's working? I checked it out and it's building a new stdenv but there's gcc invocations all over the place.

BTW, I suppose this effort should also include a purer stdenv, here's a snippet from the openssl build:

```
post-installation fixup
gzipping man pages in /nix/store/ck9iq0k50bq0izlqiqx96z26vvyd63rg-openssl-1.0.1i
readlink: illegal option -- f
usage: readlink [-n] [file ...]
```
