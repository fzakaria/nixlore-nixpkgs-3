From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] R: 3.2.4 -> 3.3.2
Date: Mon, 27 Feb 2017 09:41:22 +0000
Message-ID: <22817.c282672220@nixpkgs.nixlore.dev>
In-Reply-To: <22817@nixpkgs.nixlore.dev>
References: <22817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22817#issuecomment-282672220
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Trying to test now. Just at the moment running `pkgs/development/r-modules$ nix-build test-evaluation.nix` on commit 4c2d75f58c8e0133e8148ea1191e52f70d88dc4d is hanging with hundreds/thousands of messages like:

```
...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/w7vrygwn1z466bgrafsjvprkxbalg4bz.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/yh6hz97k25cjcbks0g2yvx49ay6z23r8.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/l760g144v984jbm3kinxhl44693x3rm6.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/rrdzdk8ch21jvpfdxjngc9n49wgmxi4r.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/s8yvbk11xg0mrj8k6gw8k8ig5q6ag1b7.narinfo’ after 5 seconds...
...
```
