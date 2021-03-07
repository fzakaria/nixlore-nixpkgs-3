From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Sun, 07 Mar 2021 11:27:54 +0000
Message-ID: <71554.c792261602@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-792261602
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend you to look into these error messages:

```
sh: /lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib:/usr/lib:/usr/lib32: No such file or directory
```

and/or erase all Steam state in your home dir (except for games).

Anyhow, make new bug reports from now on please. A ton of things have changed since the original report in this issue.
