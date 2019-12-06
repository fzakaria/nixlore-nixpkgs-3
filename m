From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust package fails to build after most recent nixos-unstable upgrade
Date: Fri, 06 Dec 2019 11:18:25 +0000
Message-ID: <74812.c562534873@nixpkgs.nixlore.dev>
In-Reply-To: <74812@nixpkgs.nixlore.dev>
References: <74812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74812#issuecomment-562534873
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens Can you still reproduce this?
I am running
```
let
  pkgs = import ./. { };
in pkgs.callPackage ../nixpkgs-wayland/pkgs-disabled/wldash { }
```
this both from nixpkgs master and unstable and it seems to work fine
