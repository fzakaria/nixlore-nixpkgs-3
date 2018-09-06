From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Thu, 06 Sep 2018 22:15:46 +0000
Message-ID: <38991.c419258667@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419258667
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm an occasional nix user, and I run into this issue every time I download new nar packages. One 5-line error message for each package. Mostly I just ignore it, but when I am feeling energetic, I look up the work-around from Oct 2016 in https://github.com/NixOS/nixpkgs/issues/8398#issuecomment-251287741 and apply it. It seems to work fine.

Help me understand why, two years later, nixpkgs (or: at least the part of the installer that calls perl, which then gripes) doesn't act like that work-around is always in place? Other work was considered higher priority? The work-around is a bad idea? The work-around would take a lot of work to integrate properly? Something else?

For me, the issue is not as broad as locale support in general. It's just the UX for installing / updating packages.
