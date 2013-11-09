From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuplot on MacOS X (2nd attempt at #1166)
Date: Sat, 09 Nov 2013 13:52:11 +0000
Message-ID: <1190.c28127482@nixpkgs.nixlore.dev>
In-Reply-To: <1190@nixpkgs.nixlore.dev>
References: <1190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1190#issuecomment-28127482
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it would be theoretically best if the core (needed for compiling stuff) could be factored out and shared (perhaps just by splitting the resulting binaries into multiple outputs). A quick search shows that e.g. [Ubuntu does it](http://packages.ubuntu.com/saucy/emacs23-bin-common), so it's possible to take inspiration how to do the build if it's more complicated.
