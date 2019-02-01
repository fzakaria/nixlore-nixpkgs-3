From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: expose compilation option to enable postgres support
Date: Fri, 01 Feb 2019 22:40:32 +0000
Message-ID: <54593.c459892638@nixpkgs.nixlore.dev>
In-Reply-To: <54593@nixpkgs.nixlore.dev>
References: <54593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54593#issuecomment-459892638
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope it works. The problem I've got most likely isn't related to this PR:
```
$ sudo freeswitch
Cannot open pid file /nix/store/p3bi9mli3cfldsnh3kls1wz2kdvkx439-freeswitch-1.6.20/var/run/freeswitch/freeswitch.pid.
```
