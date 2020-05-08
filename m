From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: ship dbus system services
Date: Fri, 08 May 2020 09:51:00 +0000
Message-ID: <85855.c625736967@nixpkgs.nixlore.dev>
In-Reply-To: <85855@nixpkgs.nixlore.dev>
References: <85855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85855#issuecomment-625736967
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, `syhncthingtray` from `nixpkgs.syncthingtray`, prints:

```
"Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken."
```

I'm using `startx` as my display manager and I'm using `awesome` as my desktop environment but I don't use `services.xserver.windowManager.awesome.enable`. Not sure if that matters..

EDIT: Currently I can't identify another program that spits this message, although IIRC I saw it coming out of other programs as well. This could be an upstream issue as well.
