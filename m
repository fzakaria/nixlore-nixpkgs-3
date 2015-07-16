From: "jcbrand" <jcbrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hash mismatch for jmtpfs
Date: Thu, 16 Jul 2015 15:59:22 +0000
Message-ID: <8857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8857
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to install jmtpfs (by adding it to .configuration.nix), I get a hash mismatch error.

I ran `nixos-rebuild switch --upgrade`

Here's the error output:

> 100  168k    0  168k    0     0   112k      0 --:--:--  0:00:01 --:--:--  457k
> output path ‘/nix/store/xz3rr4rp5w7jgaqba7kpxmyc9lp8ym03-v0.5.zip’ should have sha256 hash ‘09fw4g350mjz1mnga7ws5nvnsnfzs8s7cscl300mas1m9s6vmhz6’, instead has ‘13nwcqzcif0i3l8n3277ram0vjaam5ja5blbrjnifrz3jmvpmynz’
> cannot build derivation ‘/nix/store/4f997pmmmxn39cw1n780axz57azcra74-jmtpfs-0.5.drv’: 1 dependencies couldn't be built

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8857
