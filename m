From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Readline 6.3 patches for CVE-2014-2524
Date: Thu, 21 Aug 2014 08:59:40 +0000
Message-ID: <3706.c52894978@nixpkgs.nixlore.dev>
In-Reply-To: <3706@nixpkgs.nixlore.dev>
References: <3706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3706#issuecomment-52894978
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency creep is fun: readline -> gdb -> valgrind -> (!) llvm -> mesa ->> gtk and qt -> half of packages.

I think we've had the same with ncurses some months ago. It would be nice to get rid of similar build-dep chains (beware: multiple-output is useless for that purpose).
