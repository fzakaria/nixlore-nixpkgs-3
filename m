From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system regularly freezing
Date: Wed, 22 May 2019 20:08:23 +0000
Message-ID: <61851.c494951573@nixpkgs.nixlore.dev>
In-Reply-To: <61851@nixpkgs.nixlore.dev>
References: <61851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61851#issuecomment-494951573
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My mouse won't use and the shortcuts to switch out of x11 don't work.

In case it helps (this saved me a couple of times): If it's only X11 you should be able to switch to another virtual console after leaving the RAW mode: https://en.wikipedia.org/wiki/Magic_SysRq_key#Commands ("Switch the keyboard from raw mode, used by programs such as X11 and SVGALib, to XLATE mode"). 

If that works you might be able to obtain more debug information / logs (these issues are unfortunately difficult to track down...).
