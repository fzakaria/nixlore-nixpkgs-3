From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn time changed their package format / download source
Date: Tue, 14 Jul 2015 19:49:36 +0000
Message-ID: <8800.c121357792@nixpkgs.nixlore.dev>
In-Reply-To: <8800@nixpkgs.nixlore.dev>
References: <8800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8800#issuecomment-121357792
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sv244 Thanks, that saved me of unnecessary searching.

Running nwjs without popcorntime works correctly, but it does still it'll result in:

```
[30619:0714/214827:ERROR:browser_main_loop.cc(170)] Running without the SUID sandbox! See https://code.google.com/p/chromium/wiki/LinuxSUIDSandboxDevelopment for more information on developing with the sandbox on.
ATTENTION: default value of option force_s3tc_enable overridden by environment.
```

So, both of these can be ignored. The problem is with:

```
[29626:0714/214041:FATAL:udev_loader.cc(36)] Check failed: false. 
```
