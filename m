From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc: fix for cross
Date: Fri, 05 Jan 2018 19:21:45 +0000
Message-ID: <33478.c355642029@nixpkgs.nixlore.dev>
In-Reply-To: <33478@nixpkgs.nixlore.dev>
References: <33478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33478#issuecomment-355642029
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `bc` cross, requires readline fix as well.

Tested with:

```
nix-build --arg crossSystem '(import ./lib).systems.examples.raspberryPi' -A bc
```
