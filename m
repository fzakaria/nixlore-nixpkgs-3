From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling networking.networkmanager introduces 5s pause during boot
Date: Wed, 06 Sep 2017 09:48:55 +0000
Message-ID: <28987.c327433828@nixpkgs.nixlore.dev>
In-Reply-To: <28987@nixpkgs.nixlore.dev>
References: <28987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28987#issuecomment-327433828
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan Can you get the strace from nscd also? Does the problem goes away, when you disable nscd?

```
services.nscd.enable = false;
```
