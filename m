From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Thu, 07 Mar 2019 17:24:32 +0000
Message-ID: <56904.c470617359@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-470617359
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can it be that you have the same problem?

I don't know ... I guess journalctl does not give me the `nixos-rebuild` logs, right?

> There should be another kernel bump incoming.

I'll wait for that.

> Does the same happen with 4.19?

I'll test after the 4.14 bump if it doesn't work.

> bisect

I guess bisecting is not a option for me right now as I'm on a low-power device (Thinkpad X220) and rebuilding the kernel takes ... long. Too long on that device. And my workstation is not yet connected to the internet as I moved two weeks ago and do not yet have a provider.

>  Without some concrete info like logs, it seems hard to report anywhere

What kind of logs would we need?
