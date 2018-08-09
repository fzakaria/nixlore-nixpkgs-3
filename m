From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 09 Aug 2018 19:09:24 +0000
Message-ID: <43795.c411864766@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-411864766
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really? The first package I checked on their package list (python2) depends on: https://pkgs.alpinelinux.org/contents?branch=edge&name=sqlite-libs&arch=x86&repo=main which contains `/usr/lib/libsqlite3.so.0`. Doesn't sound very statically linked to me.
