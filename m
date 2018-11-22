From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: cherry-pick upstream patch for ipv6 url parsing
Date: Thu, 22 Nov 2018 06:25:40 +0000
Message-ID: <50905.c440925725@nixpkgs.nixlore.dev>
In-Reply-To: <50905@nixpkgs.nixlore.dev>
References: <50905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50905#issuecomment-440925725
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nix build -f nixos/release.nix tests.ipv6.x86_64-linux`, fails currently on master, works with this PR.

Note that this test failure is presently blocking the unstable channel.
