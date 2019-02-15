From: "mviereck" <mviereck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11docker: init at 5.4.1
Date: Fri, 15 Feb 2019 16:57:54 +0000
Message-ID: <55723.c464122334@nixpkgs.nixlore.dev>
In-Reply-To: <55723@nixpkgs.nixlore.dev>
References: <55723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55723#issuecomment-464122334
X-GitHub-Login: mviereck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am the developer of x11docker, and I stumbled over this thread yet.
Thank you, I am honoured that you like to integrate x11docker into NixOS!

If there is anything needed to adjust x11docker for NixOS, please tell me. I once did some basic test runs in a NixOS VM, but did not check out all possible setups.

> It appears we need to package kaptain for that gui, so why not just disable that for now? The command line client is (at least to me) the most interesting part of x11docker.

I am currently looking at the `x11docker-gui` issues mentioned above. However, the interesting part is the `x11docker` script itself, and it needs no other files.

x11docker-gui runs as well with image `x11docker/kaptain`. I have the impression that it is used more often than a native `kaptain` installation.
