From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.network.ssh.enable` breaks initrd build
Date: Tue, 16 Aug 2016 21:33:33 +0000
Message-ID: <17767.c240246342@nixpkgs.nixlore.dev>
In-Reply-To: <17767@nixpkgs.nixlore.dev>
References: <17767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17767#issuecomment-240246342
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's that `cp -pv` step that fails in extra-utils. I'm not sure why. By the way, is there a flag to set somewhere on the command line so I get `set -x` in every bash script?

Attached is the build log, but it doesn't look very helpful.

[dropbear-failure.log.txt](https://github.com/NixOS/nixpkgs/files/421325/dropbear-failure.log.txt)
