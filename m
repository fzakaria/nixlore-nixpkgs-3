From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ATI] X11 broken: display sleeps and won't wake
Date: Mon, 24 Nov 2014 05:34:27 +0000
Message-ID: <5101.c64153770@nixpkgs.nixlore.dev>
In-Reply-To: <5101@nixpkgs.nixlore.dev>
References: <5101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5101#issuecomment-64153770
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With both `nomodeset` and `radeon.dpm=0`, the monitors don't go to sleep, but I see X try to start several times and am left with text consoles.  X.0.log: https://gist.github.com/falsifian/03ed0791529caacb2eac
