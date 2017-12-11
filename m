From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC/RDY] neomutt: 2017-12-08 -> 2017-12-15
Date: Mon, 11 Dec 2017 14:19:48 +0000
Message-ID: <32546.c350737008@nixpkgs.nixlore.dev>
In-Reply-To: <32546@nixpkgs.nixlore.dev>
References: <32546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32546#issuecomment-350737008
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toogley The build still succeeds without the `-lidn` line but I get this (again):

```
/nix/store/519cp7axvh8s6d8bxwbif7ki09a422kb-neomutt-20171208/bin/neomutt: error while loading shared libraries: libidn.so.11: cannot open shared object file: No such file or directory
```

The patch that I provided to neomutt to fix that specific issue was merged but only affects the old autoconfigure script.
