From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Thu, 18 Apr 2019 18:01:23 +0000
Message-ID: <58606.c484618057@nixpkgs.nixlore.dev>
In-Reply-To: <58606@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#issuecomment-484618057
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the header situation isn't quite fixed yet. Still lots of references to `/nix/store/97kxpc2dwrxxrqcda1f2c5h5mirh2kwl-glibc-2.27-armv7l-unknown-linux-gnueabihf-dev/include` in `libgcc_s.so.1` and `libgomp.so.1.0.0`
