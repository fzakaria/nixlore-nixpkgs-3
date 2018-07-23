From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zookeeper 3.4.12 Epoll bug: Function not implemented
Date: Mon, 23 Jul 2018 08:26:45 +0000
Message-ID: <43803.c406979944@nixpkgs.nixlore.dev>
In-Reply-To: <43803@nixpkgs.nixlore.dev>
References: <43803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43803#issuecomment-406979944
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i study it for a while, it is caused by the jdk.
this jdk can't run on this system.
when i use it, the old normal operation turn into the Function not implemented

```shell
[op@nn ~] uname -a
Linux nn 2.6.32-431.el6.x86_64 #1 SMP Sun Nov 10 22:19:54 EST 2013 x86_64 x86_64 x86_64 GNU/Linux

export JAVA_HOME=/nix/store/f6s6xd2cvcqhaw8i3hkb481ywdxn24l6-openjdk-8u172b11
```
