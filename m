From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove Unstable Rust Packaging?
Date: Wed, 08 Jul 2015 05:56:24 +0000
Message-ID: <8697.c119447466@nixpkgs.nixlore.dev>
In-Reply-To: <8697@nixpkgs.nixlore.dev>
References: <8697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8697#issuecomment-119447466
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 and @Tobba have a [working solution](https://github.com/Ericson2314/nixos-configuration/blob/dell/user/.nixpkgs/rustc-nightly.nix) that uses the upstream nightlies and is [parametrized by a nightly date and a hash of the downloaded archive](https://github.com/Ericson2314/nixos-configuration/blob/dell/user/.nixpkgs/config.nix#L80-L83).
