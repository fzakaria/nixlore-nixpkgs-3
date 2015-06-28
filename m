From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All stdenvs should have a generic libc attribute
Date: Sun, 28 Jun 2015 13:55:11 +0000
Message-ID: <6221.c116281633@nixpkgs.nixlore.dev>
In-Reply-To: <6221@nixpkgs.nixlore.dev>
References: <6221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6221#issuecomment-116281633
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

I have tried and failed to get nix going on [alpine linux](http://alpinelinux.org/) which uses musl in place of glibc. At this point in history, linux != glibc.

It would be cool to have musl or uclibc based binary channels. This avoids glibc's kernel requirements which shuts out kernels prior to 2.6.32 among other things. Musl can use any 2.6 kernel and uclibc has threading implementations that can support even 2.4 kernels.
