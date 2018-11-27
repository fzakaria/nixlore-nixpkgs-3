From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkpasswd doesn't cross compile
Date: Tue, 27 Nov 2018 16:30:30 +0000
Message-ID: <51112.c442124211@nixpkgs.nixlore.dev>
In-Reply-To: <51112@nixpkgs.nixlore.dev>
References: <51112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51112#issuecomment-442124211
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't get the below so?

```
 9929 building
 9930 /bin/sh: pkg-config: not found
 9931 /bin/sh: pkg-config: not found
 9932 /bin/sh: pkg-config: not found
 9933 armv7l-unknown-linux-gnueabihf-gcc   -g -O2 -MM -MG *.c > Makefile.depend
 9934 /bin/sh: pkg-config: not found
```

Interesting.
