From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix virtualType for network-interfaces-scripted
Date: Thu, 01 Feb 2018 10:31:52 +0000
Message-ID: <34442.c362224834@nixpkgs.nixlore.dev>
In-Reply-To: <34442@nixpkgs.nixlore.dev>
References: <34442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34442#issuecomment-362224834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34442&attempt_id=65691b79-060d-4e20-9e50-9197ad4c6fb4)

Partial log (click to expand)
```
error: attribute ‘tests’ in selection path ‘tests.tests.networking.scripted.virtual’ not found
```
