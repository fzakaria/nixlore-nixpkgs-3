From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: refactor & add optional dependencies
Date: Wed, 25 Feb 2015 09:31:34 +0000
Message-ID: <6422.c75930359@nixpkgs.nixlore.dev>
In-Reply-To: <6422@nixpkgs.nixlore.dev>
References: <6422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6422#issuecomment-75930359
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do generate the xorg expression (or at least I do re-generate it), only the tarball list is updated by hand, as they no longer make whole-xorg releases (named X11R7.x). I just follow their release announcement list...
