From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iputils: 20151218 -> 20161105
Date: Thu, 16 Feb 2017 11:09:40 +0000
Message-ID: <22822.c280302320@nixpkgs.nixlore.dev>
In-Reply-To: <22822@nixpkgs.nixlore.dev>
References: <22822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22822#issuecomment-280302320
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a convienient way to run all tests in `nixos/tests/networking.nix` @wkennington?
Currently I do something like: 

```
nix-build nixos/release.nix -A tests.networking.networkd.bridge
```
