From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 2.2.0 -> 2.6.0
Date: Wed, 05 Jun 2019 20:51:53 +0000
Message-ID: <62711.c499250682@nixpkgs.nixlore.dev>
In-Reply-To: <62711@nixpkgs.nixlore.dev>
References: <62711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62711#issuecomment-499250682
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nox-review` builds for me non-nixos linux x86_64. On macos 10.13 it fails simply because it's based on top of a macos-broken `master` - rebased on top of 57507ca0b it builds fine.
