From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Wed, 22 Oct 2014 23:03:06 +0000
Message-ID: <1424.c60169754@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-60169754
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see what @7c6f434c's example has to do with the use of /bin/sh. If `system()` called sh in $PATH while there is a conflicting $LD_LIBRARY_PATH, couldn't you get exactly the same problem?

With PATH, you'd get _new_ sh linked against new glibc.
