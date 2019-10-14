From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I access SELinux Python bindings?
Date: Mon, 14 Oct 2019 11:14:46 +0000
Message-ID: <70980.c541618062@nixpkgs.nixlore.dev>
In-Reply-To: <70980@nixpkgs.nixlore.dev>
References: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980#issuecomment-541618062
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Nope, `selinux-python` package doesn't provide `selinux` python package, you can see:

`$PWD`: `/nix/store/pjzm8wikvsfkyr3y8qhqncq9w9ard77f-selinux-python-2.7/lib/python3.7/site-packages`

```
$ ls -lah
total 112K
dr-xr-xr-x. 4 uc uc   92  1. 1.  1970 .
dr-xr-xr-x. 3 uc uc   27  1. 1.  1970 ..
-r-xr-xr-x. 1 uc uc 101K  1. 1.  1970 seobject.py
dr-xr-xr-x. 2 uc uc 4,0K  1. 1.  1970 sepolgen
dr-xr-xr-x. 5 uc uc  263  1. 1.  1970 sepolicy
-r--r--r--. 1 uc uc  227  1. 1.  1970 sepolicy-1.1-py3.7.egg-info
```
