From: "pierrebeaucamp" <pierrebeaucamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BashOnWindows needs patch for lndir
Date: Fri, 01 Sep 2017 20:10:15 +0000
Message-ID: <27808.c326673342@nixpkgs.nixlore.dev>
In-Reply-To: <27808@nixpkgs.nixlore.dev>
References: <27808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27808#issuecomment-326673342
X-GitHub-Login: pierrebeaucamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps, there is an implementation of `lndir` using `/bin/sh` in an older version of X11:
https://opensource.apple.com/source/X11/X11-0.46.4/lndir.sh
