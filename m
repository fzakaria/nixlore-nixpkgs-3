From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo (Rust) is a very old version v0.13.0-nightly
Date: Mon, 09 Dec 2019 12:41:12 +0000
Message-ID: <75333.c563220407@nixpkgs.nixlore.dev>
In-Reply-To: <75333@nixpkgs.nixlore.dev>
References: <75333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75333#issuecomment-563220407
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryanpeach I suspect your old cargo version might be coming from an ancient rustup toolchain.

Please uninstall (comment) rustup, rebuild, then check again. If that changes the version number, you weren't using nixpkgs-provided cargo.
