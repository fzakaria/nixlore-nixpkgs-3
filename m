From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cross-compilation to aarch64-unknown-linux-musl
Date: Fri, 06 Sep 2019 18:21:48 +0000
Message-ID: <66617.c528961888@nixpkgs.nixlore.dev>
In-Reply-To: <66617@nixpkgs.nixlore.dev>
References: <66617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66617#issuecomment-528961888
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would like to merge as-is on September 12 unless anyone minds otherwise (cc @matthewbauer @Mic92), verified this introduces no regressions while allowing cross to `aarch64-unknown-linux-musl`. I also verified this is not required for `x86_64-unknown-linux-musl`.
