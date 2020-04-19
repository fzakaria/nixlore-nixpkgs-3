From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Rust] How to package crate without Cargo.lock
Date: Sun, 19 Apr 2020 17:19:17 +0000
Message-ID: <29981.c616187582@nixpkgs.nixlore.dev>
In-Reply-To: <29981@nixpkgs.nixlore.dev>
References: <29981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29981#issuecomment-616187582
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. We mostly build applications with very few exceptions. There are now mechanism to add missing `Cargo.lock` files: https://github.com/NixOS/nixpkgs/blob/d96959a6296b8ff44787236ee4ba138678360543/pkgs/tools/package-management/cargo-license/default.nix#L14
