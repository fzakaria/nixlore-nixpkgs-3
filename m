From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail --help doesn't work
Date: Mon, 16 Jul 2018 07:12:43 +0000
Message-ID: <43487.c405164576@nixpkgs.nixlore.dev>
In-Reply-To: <43487@nixpkgs.nixlore.dev>
References: <43487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43487#issuecomment-405164576
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, strace output:

```
mkdir("/run/firejail/network")
```
There is also the same (as network) for `bandwidth`, `name`,  `x11`, etc.
