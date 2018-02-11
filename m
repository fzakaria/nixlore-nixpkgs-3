From: "titanous" <titanous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compile kernel with retpoline GCC support
Date: Sun, 11 Feb 2018 23:02:17 +0000
Message-ID: <34383.c364798386@nixpkgs.nixlore.dev>
In-Reply-To: <34383@nixpkgs.nixlore.dev>
References: <34383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34383#issuecomment-364798386
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also see the same thing:

```
$ cat /sys/devices/system/cpu/vulnerabilities/spectre_v2
Vulnerable: Minimal generic ASM retpoline
```
