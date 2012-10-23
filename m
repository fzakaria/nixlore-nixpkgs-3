From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mostly blank screen after x-updates merge.
Date: Tue, 23 Oct 2012 18:50:10 +0000
Message-ID: <163.c9713369@nixpkgs.nixlore.dev>
In-Reply-To: <163@nixpkgs.nixlore.dev>
References: <163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163#issuecomment-9713369
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see anything wrong in dmesg, the only suspicious line is
[   13.464859] mtrr: no more MTRRs available
but I don't understand whether it could be connected to the problems or not.

The fglrx error really does seem like it's a wrong version for your kernel, but I don't have a clue why you're linking to **nvidia** issue...

It's very unlikely that you're the first one to encounter this problem (across all distros), try searching. Good luck!
