From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU radio 3.8 update meta issue
Date: Mon, 15 Feb 2021 18:58:07 +0000
Message-ID: <82263.c779400020@nixpkgs.nixlore.dev>
In-Reply-To: <82263@nixpkgs.nixlore.dev>
References: <82263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82263#issuecomment-779400020
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As gnuraido 3.9 was [released last month](https://www.gnuradio.org/news/2021-01-17-gnu-radio-v3.9.0.0-release/), how does this fit in the grand scheme of things?
As it changes the python binding generator from SWIG to PyBind, I suspect it will also have varying support in the out of tree modules in the beginning. So the question is, can we reasonably support 3 different gnuradio versions? Do we want to test the 3.9 build against gnuradio.pkgs (#106599) PR? Or do we want to get that merged first? I did some experiments on top of the branch and it seems to not require that many changes. There are still a few issues, but I wanted to check here before investing too much time into it.
