From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: default `nix.useSandbox` to `true`.
Date: Sun, 16 Sep 2018 18:41:32 +0000
Message-ID: <44190.c421810867@nixpkgs.nixlore.dev>
In-Reply-To: <44190@nixpkgs.nixlore.dev>
References: <44190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44190#issuecomment-421810867
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc the reason it was disabled by default for nixos in particular is that nixos involves many trivial builds (unit files and such), where the startup cost can increase the build time by a significant factor. Still I'm fully :+1: on this change!
