From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: Correct `wrapProgram` invocations
Date: Fri, 05 May 2017 12:56:59 +0000
Message-ID: <25183.c299457502@nixpkgs.nixlore.dev>
In-Reply-To: <25183@nixpkgs.nixlore.dev>
References: <25183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25183#issuecomment-299457502
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`alarm-clock-applet` seem to be broken by this PR as well. https://hydra.nixos.org/build/52065714

```
glibPreFixupPhase
post-installation fixup
find: '/nix/store/bmbzpmhlh458h5lwdl9x5bv7rlz2yw4f-alarm-clock-applet-0.3.4/libexec': No such file or directory
Wrapping program /nix/store/bmbzpmhlh458h5lwdl9x5bv7rlz2yw4f-alarm-clock-applet-0.3.4/bin/alarm-clock-applet

builder for ‘/nix/store/ylfyibdk8wbayn03234wa3yfjh736l6r-alarm-clock-applet-0.3.4.drv’ failed with exit code 1
```
