From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `who` and `w` doesn't show the X session and X consoles when using slim or SDDM for DM
Date: Tue, 04 Oct 2016 14:57:41 +0000
Message-ID: <19220.c251413385@nixpkgs.nixlore.dev>
In-Reply-To: <19220@nixpkgs.nixlore.dev>
References: <19220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19220#issuecomment-251413385
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to works with gdm 3.22 on master:

```
who -H -p -u
NAME     LINE         TIME             IDLE          PID COMMENT
groxxda  tty2         2016-10-03 16:46  old         1249 (:0)
```
