From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Albert help request]: open file with nautilus instead of chrome
Date: Sat, 06 May 2017 17:11:07 +0000
Message-ID: <25556.c299653448@nixpkgs.nixlore.dev>
In-Reply-To: <25556@nixpkgs.nixlore.dev>
References: <25556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25556#issuecomment-299653448
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would run `strace` and look at all `execve` calls and also `open` outside of `/nix/`
