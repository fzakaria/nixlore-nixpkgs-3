From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too slow downloads from cache
Date: Wed, 04 May 2022 11:32:12 +0000
Message-ID: <8502.c1117204199@nixpkgs.nixlore.dev>
In-Reply-To: <8502@nixpkgs.nixlore.dev>
References: <8502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8502#issuecomment-1117204199
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

50 KByte = 0.4 Mbit on a 50 Mbit downlink. vpn via madrid, spain. normally much faster
probably just this one file. package is jre &rarr; openjdk-17.0.3+7

```
curl -O https://cache.nixos.org/nar/01vxcvf7l3dc1b0rny68zs8gviygfaiz0cgbqs831v15d20dzywi.nar.xz

  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0  337M    0 1163k    0     0  74237      0  1:19:22  0:00:16  1:19:06 40456
  0  337M    0 1347k    0     0  71694      0  1:22:11  0:00:19  1:21:52 51594
  0  337M    0 1855k    0     0  63066      0  1:33:25  0:00:30  1:32:55 55141

dig +short cache.nixos.org
dualstack.v2.shared.global.fastly.net.
151.101.134.217
```

edit: download finished fast. just the start was slow
