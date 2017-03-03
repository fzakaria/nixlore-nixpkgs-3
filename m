From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uriparser: 0.8.2 -> 0.8.4 + fixed build
Date: Fri, 03 Mar 2017 18:05:56 +0000
Message-ID: <23456.c284026736@nixpkgs.nixlore.dev>
In-Reply-To: <23456@nixpkgs.nixlore.dev>
References: <23456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23456#issuecomment-284026736
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the bin from the package :

```bash
[demo@nixos:~/testbuild/uriparser]$ ./result/bin/uriparse https://nixos.org/nixos/security.html
uri:          https://nixos.org/nixos/security.html
scheme:       https
hostText:     nixos.org
 .. pathSeg:  nixos
 .. pathSeg:  security.html
absolutePath: false
```
