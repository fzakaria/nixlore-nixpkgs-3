From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to 18.03 restarted display manager
Date: Sat, 24 Mar 2018 19:34:31 +0000
Message-ID: <37739.c375918980@nixpkgs.nixlore.dev>
In-Reply-To: <37739@nixpkgs.nixlore.dev>
References: <37739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37739#issuecomment-375918980
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might explain it:

```
Mar 24 19:15:04 guava systemd[1]: Stopping X11 Server...
Mar 24 19:15:58 guava systemd[1]: Starting X11 Server...
Mar 24 19:15:58 guava systemd[1]: Started X11 Server.
```
