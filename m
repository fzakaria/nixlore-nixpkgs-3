From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sun, 10 Jul 2016 17:05:32 +0000
Message-ID: <16807.c231599377@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231599377
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in three release windows time(6*3 weeks), if someone wants to build rust
on nixos arm they'll have to download the 1.9.0 binary to compile 1.10 1.11
1.12 1.13? What if for some reason an old version has an arm related bug
and they're stuck in the middle of the bootstrapping chain, submitting
patches for an old version?
