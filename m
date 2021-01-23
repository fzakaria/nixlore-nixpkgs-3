From: "jtrakk" <jtrakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Linux audit subsystem
Date: Sat, 23 Jan 2021 00:04:40 +0000
Message-ID: <11864.c765790827@nixpkgs.nixlore.dev>
In-Reply-To: <11864@nixpkgs.nixlore.dev>
References: <11864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11864#issuecomment-765790827
X-GitHub-Login: jtrakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [`go-audit` Nixpkgs packaging request](https://github.com/NixOS/nixpkgs/issues/110554) may interest some people here. go-audit is a replacement for the userspace part of auditd, and offers a number of significant usability improvements:

> We developed the project go-audit as a replacement for the userspace part of auditd, with the following goals in mind:
> 
> Convert auditd’s multiline events into a single JSON blob
> Speak directly to the kernel via netlink
> Be (very) performant
> Do minimal (or zero) filtering of events on the hosts themselves
