From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel versions 4.4 and 4.10 don't build on nixos-unstable Aarch64
Date: Tue, 02 Jun 2020 15:00:19 +0000
Message-ID: <64916.c637599539@nixpkgs.nixlore.dev>
In-Reply-To: <64916@nixpkgs.nixlore.dev>
References: <64916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64916#issuecomment-637599539
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I'm aware, we're still hacking around this whenever the kernel adds support for cpu features, or worse, disabling them entirely like `CRYPTO_AEGIS128_SIMD` in https://github.com/NixOS/nixpkgs/commit/0e670a2e678ae8d23694d20848c558a3f17251f9.
