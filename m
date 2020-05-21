From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doas: let wheel keepEnv by default
Date: Thu, 21 May 2020 21:50:37 +0000
Message-ID: <88546.c632364727@nixpkgs.nixlore.dev>
In-Reply-To: <88546@nixpkgs.nixlore.dev>
References: <88546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88546#issuecomment-632364727
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused.

```
[cole@xeep:~]$ echo $TEST
foo

[cole@xeep:~]$ sudo bash

[root@xeep:/home/cole]# echo $TEST

```
