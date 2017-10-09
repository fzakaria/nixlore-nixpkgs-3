From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Rust] How to package crate without Cargo.lock
Date: Mon, 09 Oct 2017 15:44:54 +0000
Message-ID: <29981.c335197505@nixpkgs.nixlore.dev>
In-Reply-To: <29981@nixpkgs.nixlore.dev>
References: <29981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29981#issuecomment-335197505
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how you could package without a `Cargo.lock` as this would mean that tha dependencies can change over time. 

Maybe you could try to provide a Cargo.lock file as part of your nix derivation if upstream doesn't provide one.
