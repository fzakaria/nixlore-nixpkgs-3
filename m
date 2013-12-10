From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make stdenv build on Debian Squeeze
Date: Tue, 10 Dec 2013 21:55:38 +0000
Message-ID: <1354.c30272144@nixpkgs.nixlore.dev>
In-Reply-To: <1354@nixpkgs.nixlore.dev>
References: <1354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1354#issuecomment-30272144
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm certainly for more purity (note: these problems don't occur for those who use chroot builds).

When I look at configureFlags, maybe better specify it there? Could it be that it also picks some the other tools from /usr/bin?
