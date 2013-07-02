From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATI driver trouble
Date: Tue, 02 Jul 2013 22:09:49 +0000
Message-ID: <687.c20382600@nixpkgs.nixlore.dev>
In-Reply-To: <687@nixpkgs.nixlore.dev>
References: <687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/687#issuecomment-20382600
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the package: https://gist.github.com/anonymous/5913594
and then:

```
hardware.firmware = [ pkgs.radeonARUBA ];
```

all of this on kernel 3.4
computer hangs before it reaches ssh server, but there is a bright side..
on both monitors I have optimal resolution 1366x786 (looks like that) and 1920x1080 (the monitor has info button on remote control)

well it hangs on the screen when it is checking/loading services

```
[ OK ] Something ....
[ OK ] Something else ...
```

or something like that...
I disabled the last service, but it stops on some other service

It hangs the same way on 3.8 kernel also.

How can I get to dmesg on this point?
I am running out of ideas...
