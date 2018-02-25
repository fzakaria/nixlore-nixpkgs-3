From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] module system: better option pretty-printing (add quotes when necessary)
Date: Sun, 25 Feb 2018 12:42:12 +0000
Message-ID: <20839.c368306225@nixpkgs.nixlore.dev>
In-Reply-To: <20839@nixpkgs.nixlore.dev>
References: <20839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20839#issuecomment-368306225
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann thanks for the ping! I've fixed the manual build and rebased on top of master

Out of added goodies, found there exist a sole option
```
services.xserver.windowManager."2bwm".enable
```
which is now correctly rendered (compare https://nixos.org/nixos/manual/options.html#opt-services.xserver.windowManager.2bwm.enable)
