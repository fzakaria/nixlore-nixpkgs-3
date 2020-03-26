From: "aniketd" <aniketd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service fails to start #2
Date: Thu, 26 Mar 2020 20:42:17 +0000
Message-ID: <74736.c604674473@nixpkgs.nixlore.dev>
In-Reply-To: <74736@nixpkgs.nixlore.dev>
References: <74736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74736#issuecomment-604674473
X-GitHub-Login: aniketd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having exactly the same issue on a new machine (no upgrade involved).

On `Crtl-Alt-F7` i see a cursor blinking continuously (this is as soon as I tried to `systemctl start display-manager.server`), while on `Ctrl-Alt-F1` I am able to see these logs:
```
Starting X11 Server...
Started X11 Server
display-manager.service: Main process exited, code=exited, status=1/FAILURE
display-manager.service: Failed with result 'exit-code'.
display-manager.service: Scheduled restart job, restart counter is at 1.
Stopped X11 Server
Starting X11 Server...
...
```
