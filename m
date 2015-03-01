From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add package: khal
Date: Sun, 01 Mar 2015 13:55:56 +0000
Message-ID: <6313.c76597688@nixpkgs.nixlore.dev>
In-Reply-To: <6313@nixpkgs.nixlore.dev>
References: <6313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6313#issuecomment-76597688
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I right with this:
``` bash
nix-build --option build-use-chroot true -A pkgs.khal -I .
```
from the nixpkgs root directory?

It just prints the output path of the derivation:
``` bash
/nix/store/<hash>-python3.4-khal-0.4.0
```
?
