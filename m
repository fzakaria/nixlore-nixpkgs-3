From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.23.2 -> 1.24.2
Date: Sun, 25 Sep 2016 11:23:38 +0000
Message-ID: <18943.c249416288@nixpkgs.nixlore.dev>
In-Reply-To: <18943@nixpkgs.nixlore.dev>
References: <18943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18943#issuecomment-249416288
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it is correct:

```
$ cp $(which busybox) foobar-busybox
$ ./foobar-busybox
BusyBox v1.24.2 () multi-call binary.
BusyBox is copyrighted by many authors between 1998-2015.
Licensed under GPLv2. See source distribution for detailed
copyright notices.
....
```
