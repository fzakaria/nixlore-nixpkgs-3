From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc-{8.2.2,8.4.3}: "useLLVM" when target is musl as well
Date: Sat, 23 Jun 2018 19:49:39 +0000
Message-ID: <42455.c399703740@nixpkgs.nixlore.dev>
In-Reply-To: <42455@nixpkgs.nixlore.dev>
References: <42455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42455#issuecomment-399703740
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this ghc822 works (again?) with cross-musl (targeting x86_64-unknown-linux-musl or aarch64-multiplatform-musl, at least for the simple "hello" package!
