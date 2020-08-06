From: "jdpiguet" <jdpiguet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: fix man page
Date: Thu, 06 Aug 2020 06:05:15 +0000
Message-ID: <69936.c669721662@nixpkgs.nixlore.dev>
In-Reply-To: <69936@nixpkgs.nixlore.dev>
References: <69936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69936#issuecomment-669721662
X-GitHub-Login: jdpiguet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue as well on Linux Mint 20 Ulyana (based on Ubuntu 20.04):
```
jdp@mint:~$ man lsof
man: can't open /usr/share/man/./version: No such file or directory
No manual entry for lsof
jdp@mint:~$ 

```
