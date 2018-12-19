From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] playerctl: 0.6.1 -> 2.0.1
Date: Wed, 19 Dec 2018 17:40:21 +0000
Message-ID: <52150.c448682225@nixpkgs.nixlore.dev>
In-Reply-To: <52150@nixpkgs.nixlore.dev>
References: <52150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52150#issuecomment-448682225
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `yabar-unstable`. cc @Ma27 as I noticed you contribute upstream to yabar.

Result of [nix-review](https://github.com/Mic92/nix-review) pr 52150

  1 package failed to build:
- yabar-unstable

  3 package were build:
- i3blocks
  - i3lock-pixeled
  - playerctl
