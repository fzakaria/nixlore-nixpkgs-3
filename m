From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nouveau loaded with nvidia
Date: Tue, 19 Sep 2017 01:45:07 +0000
Message-ID: <29514.c330403706@nixpkgs.nixlore.dev>
In-Reply-To: <29514@nixpkgs.nixlore.dev>
References: <29514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29514#issuecomment-330403706
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be loading but I'm getting an error

```
Sep 18 21:04:14 n1 display-manager[1105]: (EE) no screens found(EE)
...
Sep 18 21:04:15 n1 systemd[1]: display-manager.service: Service hold-off time over, scheduling restart.
Sep 18 21:04:15 n1 systemd[1]: Stopped X11 Server.
Sep 18 21:04:15 n1 systemd[1]: display-manager.service: Start request repeated too quickly.
Sep 18 21:04:15 n1 systemd[1]: Failed to start X11 Server.
Sep 18 21:04:15 n1 systemd[1]: display-manager.service: Unit entered failed state.
Sep 18 21:04:15 n1 systemd[1]: display-manager.service: Failed with result 'exit-code'.
```
This happens even if I just set `services.xserver.videoDrivers`.

My laptop card uses optimus. Could that have something to do with it?
