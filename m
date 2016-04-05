From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv_32bit.gcc is broken, breaking e.g. virtualbox
Date: Tue, 05 Apr 2016 06:57:19 +0000
Message-ID: <14465.c205684299@nixpkgs.nixlore.dev>
In-Reply-To: <14465@nixpkgs.nixlore.dev>
References: <14465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14465#issuecomment-205684299
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I looked quickly, the 32b toolchain was setting the interpreter be the 64b ld.so.
