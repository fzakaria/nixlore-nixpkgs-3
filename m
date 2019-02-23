From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luajit, lmdb: cross-compilation fixes
Date: Sat, 23 Feb 2019 17:23:05 +0000
Message-ID: <56143.c466670813@nixpkgs.nixlore.dev>
In-Reply-To: <56143@nixpkgs.nixlore.dev>
References: <56143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56143#issuecomment-466670813
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, and after the glibc fix (unmerged) even cross-builds succeed.  Well, except for the pointer-size limitation in `luajit`, as I didn't find a sane way of expressing that in nixpkgs ATM and not all HW can even do that... but i686->armv7 cross built for me :-)

I actually don't even need _any_ cross-builds; it's... mainly curiosity or something.
