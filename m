From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add openssh as a runtime dependency
Date: Thu, 31 Mar 2016 10:12:14 +0000
Message-ID: <14207.c203864572@nixpkgs.nixlore.dev>
In-Reply-To: <14207@nixpkgs.nixlore.dev>
References: <14207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14207#issuecomment-203864572
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about this error, is some kernel extension missing ?

```
server: running command: test -e /sys/kernel/debug/gcov
server: exit status 1
client: running command: test -e /sys/kernel/debug/gcov
client: exit status 1
```
