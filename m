From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/raspberryPi: use buildPackages for conf builders
Date: Tue, 13 Aug 2019 17:03:55 +0000
Message-ID: <66535.c520920866@nixpkgs.nixlore.dev>
In-Reply-To: <66535@nixpkgs.nixlore.dev>
References: <66535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66535#issuecomment-520920866
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently cross compiling to `aarch64` from `x86_64` so if it runs on the cross system, it'll fail with the wrong exec format on my host system. While for running `nixos-rebuild switch` on the native system (`aarch64`), I was under the thought `buildPackages` would be equivalent to the normal package set for the system so it wouldn't have any changes?
