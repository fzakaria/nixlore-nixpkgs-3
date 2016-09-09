From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ttyrec fails to start: Out of pty's
Date: Fri, 09 Sep 2016 12:37:11 +0000
Message-ID: <18460.c245900775@nixpkgs.nixlore.dev>
In-Reply-To: <18460@nixpkgs.nixlore.dev>
References: <18460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18460#issuecomment-245900775
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting:

```
$ ttyrec
open(fd, O_RDWR): Bad address
```

What terminal emulator are you using? I tried with xterm and termite.
