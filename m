From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carnix: 0.6.0 -> 0.6.5
Date: Sat, 03 Feb 2018 22:40:05 +0000
Message-ID: <34568.c362861260@nixpkgs.nixlore.dev>
In-Reply-To: <34568@nixpkgs.nixlore.dev>
References: <34568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34568#issuecomment-362861260
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ironically `cargo-vendor` has `cargo` as dependency, build with `buildRustCrate` and is then used to build `cargo` with `buildRustPackage`
