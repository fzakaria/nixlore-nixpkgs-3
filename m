From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broadcom-sta: fix build on kernel >= 4.2
Date: Sun, 20 Sep 2015 05:25:15 +0000
Message-ID: <9953.c141749168@nixpkgs.nixlore.dev>
In-Reply-To: <9953@nixpkgs.nixlore.dev>
References: <9953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9953#issuecomment-141749168
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:)

I just tested this out, and the kernel module built fine and I'm now connected to my wireless network, so this is definitely working. If there aren't any objections, I'll merge this in. As a sanity check:

```
$ uname -a
Linux cstrahan-mbp-nixos 4.2.0 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
```
