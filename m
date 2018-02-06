From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix busybox shell: fix config and enable expected features
Date: Tue, 06 Feb 2018 15:04:35 +0000
Message-ID: <34628.c363449713@nixpkgs.nixlore.dev>
In-Reply-To: <34628@nixpkgs.nixlore.dev>
References: <34628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34628#issuecomment-363449713
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill The busybox shell build now fails with:
```
/build/busybox-1.28.0/scripts/generate_BUFSIZ.sh: line 56: syntax error: you disabled math support for $((arith)) syntax
make: *** [Makefile:857: include/config/MARKER] Error 2
make: *** Waiting for unfinished jobs....
```
