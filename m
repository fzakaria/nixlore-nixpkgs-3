From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice fails to build
Date: Thu, 09 Mar 2017 18:48:16 +0000
Message-ID: <23662.c285442972@nixpkgs.nixlore.dev>
In-Reply-To: <23662@nixpkgs.nixlore.dev>
References: <23662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23662#issuecomment-285442972
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(best to exchange here rather than commenting on a commit)
LibreOffice failing to build with ICU 58.x has been fixed in [this commit](https://gerrit.libreoffice.org/gitweb?p=core.git;a=commitdiff;h=3e42714c76b1347babfdea0564009d8d82a83af4) / [this change](https://gerrit.libreoffice.org/#/c/30487/).

I am trying to figure out in which release of LO it was shipped.

EDIT: and it seems the answer is none... [Arch also sticks to ICU57](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/libreoffice-still) for LibreOffice Still.
