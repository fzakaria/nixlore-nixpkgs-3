From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: scdaemon built with gnupg21 crashes on startup
Date: Thu, 17 Nov 2016 21:47:22 +0000
Message-ID: <20484.c261380055@nixpkgs.nixlore.dev>
In-Reply-To: <20484@nixpkgs.nixlore.dev>
References: <20484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20484#issuecomment-261380055
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the output from scdaemon 2.0 (from GPGTools):

```
13:47:16 Vulcan:~ $ /usr/local/MacGPG2/libexec/scdaemon --server --verbose --no-detach
scdaemon[75260]: handler for fd -1 started
scdaemon[75260]: PC/SC OPEN failed: sharing violation (0x8010000b)
OK GNU Privacy Guard's Smartcard server ready
```
