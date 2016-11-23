From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust: "error: failed to load source for a dependency on ..."
Date: Wed, 23 Nov 2016 18:28:05 +0000
Message-ID: <19489.c262595021@nixpkgs.nixlore.dev>
In-Reply-To: <19489@nixpkgs.nixlore.dev>
References: <19489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19489#issuecomment-262595021
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what happen, if the new flag "--frozen" is used for cargo: http://doc.crates.io/faq.html#how-can-cargo-work-offline

I think in future, the current approach how nix handle rust dependencies should be replaced using http://doc.crates.io/source-replacement.html
