From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please include `vi` in minimal install image.
Date: Sat, 14 Jan 2017 01:48:17 +0000
Message-ID: <20013.c272592012@nixpkgs.nixlore.dev>
In-Reply-To: <20013@nixpkgs.nixlore.dev>
References: <20013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20013#issuecomment-272592012
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think it's important to include either `vi` or `vim` in the minimal install image.

I thought it would be best to include some links/references to show why this would be a good idea.

https://en.wikipedia.org/wiki/List_of_text_editors#System_default:
> vi is the default for Unix systems and must be included in all POSIX compliant systems

https://en.wikipedia.org/wiki/Vi:
> Over the years since its creation, vi became the de facto standard Unix editor and a nearly undisputed hacker favorite[citation needed] outside of MIT until the rise of Emacs after about 1984. The Single UNIX Specification specifies vi, so every conforming system must have it. vi is still widely used by users of the Unix family of operating systems. About half the respondents in a 1991 USENET poll preferred vi.

Some rankings I've found (in the order they appeared on my search engine - I only removed the ones preferring GUI editors or lacking `nano`):

http://www.tecmint.com/best-open-source-linux-text-editors/:
> It is one the most popular and widely used text editors among System Administrators and programmers that is why many users often refer to it as a programmer’s editor.

http://www.hostingadvice.com/blog/5-popular-text-editors-linux/:
> Vi or its later generation enhanced version, Vim, has been part of Linux from the start.

http://www.thegeekstuff.com/2009/07/top-5-best-linux-text-editors:
> Vim won by a huge margin and I don’t think this is surprise to anybody.

http://www.yolinux.com/TUTORIALS/LinuxTextEditors.html:
> This editor is ubiquitous and available on all Linux systems and is the "standard" Linux editor.

A comparison of the binary sizes according to the Arch DB (absolute and relative compared to nano):
- [`nano 2.7.3-1`](https://www.archlinux.org/packages/core/x86_64/nano/): 2.3 MB (100%)
- [`vi 1:070224-2`](https://www.archlinux.org/packages/core/x86_64/vi/): 297.0 kB (~13%)
- [`vim 8.0.0170-1`](https://www.archlinux.org/packages/extra/x86_64/vim/): 3.0 MB (~130%)
- [`emacs 25.1-3`](https://www.archlinux.org/packages/extra/x86_64/emacs/): 107.6 MB (~4,678%)

I think this comparison shows pretty well why `vi` (or `vim`) should be (and is - imho) the default editor for every GNU/Linux distribution (POSIX, UNIX, even on embedded systems, etc.) and imho most (if not all) system administrators will use `vi` and `vim`.
