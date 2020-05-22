From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra: fails to attach on KDE Plasma
Date: Fri, 22 May 2020 07:03:19 +0000
Message-ID: <88035.c632527975@nixpkgs.nixlore.dev>
In-Reply-To: <88035@nixpkgs.nixlore.dev>
References: <88035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88035#issuecomment-632527975
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried that ^ I get

```
The text leading up to this was:
--------------------------
|--- xpra/platform/xposix/xdg_helper.py (revision 26441)
|+++ xpra/platform/xposix/xdg_helper.py (revision 26442)
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
builder for '/nix/store/401r8bbi98lxv3a1d4l647vg3fy0g5da-xpra-4.0.1.drv' failed with exit code 1
```

I don't remember much about trac SVN url magic haha
