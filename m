From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lirc: upgraded to 0.9.2a
Date: Sat, 28 Feb 2015 17:29:28 +0000
Message-ID: <6608.c76535846@nixpkgs.nixlore.dev>
In-Reply-To: <6608@nixpkgs.nixlore.dev>
References: <6608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6608#issuecomment-76535846
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails for me with the following error:

```
./make_rel_symlink.py \
    //lirc-setup \
    //nix/store/rzmd5198i991vx75v6p3pw7352nzgj9r-lirc-0.9.2a/bin/lirc-setup
/nix/store/4dd49ybmqlaq2xw6cb4wxrgs51zhv19s-bash-4.3-p33/bin/bash: ./make_rel_symlink.py: /usr/bin/env: bad interpreter: No such file or directory
```

It should be easy to fix, but I remember from a previous attempt on updating lirc, that there was some problem with hardcoded paths.

@bobvanderlinden Do you have chroot builds enabled? I wonder why the build fails for me, but works for you.
