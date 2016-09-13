From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: display-manager.service restarts after nixos-rebuild switch
Date: Tue, 13 Sep 2016 21:12:14 +0000
Message-ID: <18390.c246826092@nixpkgs.nixlore.dev>
In-Reply-To: <18390@nixpkgs.nixlore.dev>
References: <18390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18390#issuecomment-246826092
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started `alarm-clock-applet` from a tty with `DISPLAY=:0.0` and got some logs:

```
** (alarm-clock-applet:7217): WARNING **: Failed to send notification: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
alarm-clock-applet: Fatal IO error 104 (Connection reset by peer) on X server :0.0.
```
