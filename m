From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add phantomjs2
Date: Thu, 09 Jul 2015 19:23:33 +0000
Message-ID: <8683.c120117036@nixpkgs.nixlore.dev>
In-Reply-To: <8683@nixpkgs.nixlore.dev>
References: <8683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8683#issuecomment-120117036
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails for me with

```
/nix/store/jm26xg0h3jcrg4bbrwiqx3jpirscdk0p-stdenv/setup: ./build.sh: /usr/bin/env: bad interpreter: No such file or directory
```

I guess you don't have chroot builds enabled.
