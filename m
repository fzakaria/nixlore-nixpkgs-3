From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bdf2psf: fix /usr/share -> /share, and don't install env-vars
Date: Thu, 03 Oct 2019 22:59:31 +0000
Message-ID: <68747.c538161088@nixpkgs.nixlore.dev>
In-Reply-To: <68747@nixpkgs.nixlore.dev>
References: <68747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68747#issuecomment-538161088
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With rnhmjoj's suggested change, this looks good to me.

This change fixes the man page too.  Before:
```
$ man bdf2psf
No manual entry for bdf2psf
```
After:
```
$ man bdf2psf
NAME
       bdf2psf - convert a BDF font to PSF format for the Linux console
...
```

Thanks!
