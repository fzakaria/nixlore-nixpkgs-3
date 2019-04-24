From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hpcups crash in libImageProcessor
Date: Wed, 24 Apr 2019 16:29:40 +0000
Message-ID: <58949.c486317719@nixpkgs.nixlore.dev>
In-Reply-To: <58949@nixpkgs.nixlore.dev>
References: <58949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58949#issuecomment-486317719
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem, and made some observations:

* hplip 3.18.5 (used in release-18.09) works, even if compiled with pkgs from release-19.03
* Here's a bug report with a proposed patch: https://bugs.launchpad.net/hplip/+bug/1787289
* ...as is probably here: https://bugs.archlinux.org/task/59548#comment172098

I didn't come around to test any of those patches thoug as I have only very limited access to my HP printer.
