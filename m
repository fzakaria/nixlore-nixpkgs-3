From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl warning: setting locale failed
Date: Fri, 19 Jun 2015 09:10:49 +0000
Message-ID: <8398.c113440460@nixpkgs.nixlore.dev>
In-Reply-To: <8398@nixpkgs.nixlore.dev>
References: <8398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8398#issuecomment-113440460
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~]$ echo $LOCALE_ARCHIVE
/run/current-system/sw/lib/locale/locale-archive
```

In this example I'm building some stuff with [mxe](http://mxe.cc/) but I'll see if I can come up with a simpler test case for reproducing the problem.
