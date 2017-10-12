From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Rust] How to package crate without Cargo.lock
Date: Thu, 12 Oct 2017 18:42:59 +0000
Message-ID: <29981.c336229269@nixpkgs.nixlore.dev>
In-Reply-To: <29981@nixpkgs.nixlore.dev>
References: <29981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29981#issuecomment-336229269
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, @Mic92 can you point me? [From what I see](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/default.nix#L110) the rust package helper simply calls `cargo build`, which should automatically find the project root and therefor the workspace configuration.
