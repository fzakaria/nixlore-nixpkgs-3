From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost17x: 1.7.1 -> 1.7.2
Date: Mon, 30 Mar 2020 17:51:26 +0000
Message-ID: <83419.c606147204@nixpkgs.nixlore.dev>
In-Reply-To: <83419@nixpkgs.nixlore.dev>
References: <83419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83419#issuecomment-606147204
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above output is from me running just that.  BTW, you can run it yourself as well:

```
nix run -I nixpkgs=channel:nixos-unstable nixpkgs.nixpkgs-review -c nixpkgs-review pr 83419
```
(There's no special maintainer permission on this; it's just a nix tool like any other.)
```
