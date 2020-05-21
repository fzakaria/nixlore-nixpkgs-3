From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: ship dbus system services
Date: Thu, 21 May 2020 07:40:17 +0000
Message-ID: <85855.c631936737@nixpkgs.nixlore.dev>
In-Reply-To: <85855@nixpkgs.nixlore.dev>
References: <85855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85855#issuecomment-631936737
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I've found another example for:

> > message bus security policy blocked the reply
>
> Can you tell me which programs those are?

`nixpkgs.picard` prints:

```
"Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken."
```
