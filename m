From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfdyndns: fix broken build
Date: Wed, 18 Dec 2019 20:51:35 +0000
Message-ID: <75865.c567207697@nixpkgs.nixlore.dev>
In-Reply-To: <75865@nixpkgs.nixlore.dev>
References: <75865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75865#issuecomment-567207697
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change in `nixos/modules/services/misc/cfdyndns.nix` is unrelated. Can you make this a different commit?

It also seems you've made this an update, but the commit doesn't reflect this being done.
Can you change `version` and have the commit message as standard in nixpkgs
```
cfdyndns: $old_version -> $new_version, fix build
```
