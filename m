From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspell-dict-de-any-igerman98: init at 20160407
Date: Sat, 21 May 2016 14:48:41 +0000
Message-ID: <15507.c220781675@nixpkgs.nixlore.dev>
In-Reply-To: <15507@nixpkgs.nixlore.dev>
References: <15507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15507#issuecomment-220781675
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't ispell deprecated? This page (https://www.gnu.org/software/ispell/) suggests to use aspell instead. (I had to look it up, because of all the ispell patches that are included in this PR.)

Hm, Archlinux has ispell, and it's smaller (almost no patching):
https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/ispell

Seems a lot of those patches belong to upstream. Are they dead?
