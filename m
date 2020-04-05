From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.30 libraries link to glibc-2.27
Date: Sun, 05 Apr 2020 09:19:08 +0000
Message-ID: <84043.c609385126@nixpkgs.nixlore.dev>
In-Reply-To: <84043@nixpkgs.nixlore.dev>
References: <84043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84043#issuecomment-609385126
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, so far the most common impurity you get (on "desktop use", unless messing with things like `$LD_LIBRARY_PATH` yourself) comes from OpenGL, i.e. the `/run/opengl-driver*` path.  At least that's my limited perception.
