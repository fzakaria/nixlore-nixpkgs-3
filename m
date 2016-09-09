From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ttyrec fails to start: Out of pty's
Date: Fri, 09 Sep 2016 12:42:29 +0000
Message-ID: <18460.c245901856@nixpkgs.nixlore.dev>
In-Reply-To: <18460@nixpkgs.nixlore.dev>
References: <18460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18460#issuecomment-245901856
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give me the permissions you have for /dev/ptmx?

```
$ ls -la /dev/ptmx 
crw-rw-rw- 1 root tty 5, 2 Sep  9 13:42 /dev/ptmx
```
