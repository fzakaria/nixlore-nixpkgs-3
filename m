From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang link time optimization not working on OSX
Date: Fri, 30 Sep 2016 18:58:11 +0000
Message-ID: <19098.c250825380@nixpkgs.nixlore.dev>
In-Reply-To: <19098@nixpkgs.nixlore.dev>
References: <19098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19098#issuecomment-250825380
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to remember that the cctools we're using has the LTO option turned off. I tried turning it on a while back and ran into issues. Perhaps it'll work nowadays but I can't look for a while.
