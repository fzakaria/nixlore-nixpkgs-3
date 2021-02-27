From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildRustCrate` cannot handle dependency to two version of the same named crates
Date: Sat, 27 Feb 2021 16:09:40 +0000
Message-ID: <70270.c787095857@nixpkgs.nixlore.dev>
In-Reply-To: <70270@nixpkgs.nixlore.dev>
References: <70270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70270#issuecomment-787095857
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica I think that this should be fixed in crate2nix `0.9.0` https://github.com/kolloch/crate2nix/issues/83
