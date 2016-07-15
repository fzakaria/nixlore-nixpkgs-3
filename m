From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmymoney: 4.7.2 -> 4.8.0
Date: Fri, 15 Jul 2016 12:23:22 +0000
Message-ID: <16926.c232937926@nixpkgs.nixlore.dev>
In-Reply-To: <16926@nixpkgs.nixlore.dev>
References: <16926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16926#issuecomment-232937926
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/run/user/1001/nix-build-kmymoney-4.8.0.drv-0/kmymoney-4.8.0/kmymoney/reports/listtable.cpp:720:1: fatal error: error writing to /run/user/1001/nix-build-kmymoney-4.8.0.drv-0/ccapieHw.s: No space left on device
```

hmm, any way we could fix this? The tests obviously need more space
