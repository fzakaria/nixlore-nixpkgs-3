From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Sun, 18 Jan 2015 23:14:21 +0000
Message-ID: <5832.c70431406@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70431406
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman yeah, it looks like there is something ..

```
[root@www:~]# systemctl status systemd-networkd-wait-online.service
● systemd-networkd-wait-online.service - Wait for Network to be Configured
   Loaded: loaded (/nix/store/m0icqj9ix19jpggj6iy6jj8gd8dbqc3l-systemd-217/example/systemd/system/systemd-networkd-wait-online.service)
   Active: inactive (dead)
     Docs: man:systemd-networkd-wait-online.service(8)

```

http://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/
