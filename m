From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nondeterministic failures in Go 1.8 derivation on Darwin
Date: Mon, 24 Jul 2017 13:40:52 +0000
Message-ID: <27611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27611
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [here](http://hydra.nixos.org/job/nixpkgs/trunk/go_1_8.x86_64-darwin) you can see that it seems to fail more often than it passes. 

Issues:
* A weird crash/timeout issue: [example 1](http://hydra.nixos.org/build/56499873/nixlog/1), [example 2](http://hydra.nixos.org/build/56366990/nixlog/1), [example 3](http://hydra.nixos.org/build/56229173/nixlog/1)
* A test that seems to fail occasionally: [example](http://hydra.nixos.org/build/56722045/nixlog/1) 

1.7 seems quite healthy: http://hydra.nixos.org/job/nixpkgs/trunk/go_1_7.x86_64-darwin

P.S: also found a weird failure on Linux [here](http://hydra.nixos.org/build/56608746/nixlog/1)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27611
