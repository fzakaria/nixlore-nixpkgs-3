From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Wed, 24 Jun 2020 11:48:30 +0000
Message-ID: <50925.c648771961@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-648771961
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 i can confirm that this now cross-compiles for `pkgsCross.aarch64-multiplatform`.
for `pkgsCross.armv7l-hf-multiplatform` it still fails with `#error "LONG_BIT definition appears wrong for platform` for me on current master.
