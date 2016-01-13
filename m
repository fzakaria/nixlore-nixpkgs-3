From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ycmd: Init at 2016-01-12
Date: Wed, 13 Jan 2016 13:55:15 +0000
Message-ID: <12159.c171297359@nixpkgs.nixlore.dev>
In-Reply-To: <12159@nixpkgs.nixlore.dev>
References: <12159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12159#issuecomment-171297359
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build for me:

```
/nix/store/9ndszsw5gziw31xx9d9bc3bfxk1x5bmm-stdenv/setup: ./build.py: /usr/bin/env: bad interpreter: No such file or directory
```

Please make sure you enable nix chroot.
