From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: use buildEnv to join mesa(noglu) and glu
Date: Wed, 27 Mar 2013 19:44:30 +0000
Message-ID: <405.c15548643@nixpkgs.nixlore.dev>
In-Reply-To: <405@nixpkgs.nixlore.dev>
References: <405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405#issuecomment-15548643
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the real scale of things fixed by this? Do I need to have X.org built with fixed Mesa to benefit?

Currently, running updated glxinfo on top of old x-updates X.org yields

```
DISPLAY=:0 /nix/store/f9f72aids0ksjilw16mngnd2ar50xqsm-glxinfo-8.0.1/bin/glxinfo 
name of display: :0
Error: couldn't find RGB GLX visual or fbconfig
```

Is this an unrelated problem? What specific application should work so I can test it before/after?
