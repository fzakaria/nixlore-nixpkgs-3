From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcapc: 2015-03.06 -> 1.0.0
Date: Thu, 02 Mar 2017 09:57:16 +0000
Message-ID: <23360.c283608819@nixpkgs.nixlore.dev>
In-Reply-To: <23360@nixpkgs.nixlore.dev>
References: <23360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23360#issuecomment-283608819
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use this package? I tried the example from the homepage:

```
$ tc filter add dev enp0s25 parent 1: bpf run bytecode "$(pcapc dst port 22)" flowid 1:10
RTNETLINK answers: Invalid argument
We have an error talking to the kernel
```
