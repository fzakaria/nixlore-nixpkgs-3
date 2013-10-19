From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: refactor package and add nixos service
Date: Sat, 19 Oct 2013 09:13:05 +0000
Message-ID: <1090.c26646531@nixpkgs.nixlore.dev>
In-Reply-To: <1090@nixpkgs.nixlore.dev>
References: <1090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26646531
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric: Ah, the plugins dir is empty!

```
$ ps -ef | grep [m]unin
root      1720     1  0 Oct18 ?        00:00:00 /nix/store/psyc426j0w4plpphgsrir7k96iaccdyw-perl-5.16.3/bin/perl -wT /nix/store/lpjyrkrpr1awsghsi6p9058dfd0jprdj-munin-2.0.17/sbin/.munin-node-wrapped --config /nix/store/25wl2cb6xhvbpf7vj2z4835pkpbvha8y-munin-node.conf --servicedir /nix/store/lqfnl2xsy5x0d7l2j2yrwpw4r8j6vmvj-munin-plugins

$ ls -l /nix/store/lqfnl2xsy5x0d7l2j2yrwpw4r8j6vmvj-munin-plugins
total 0
```
