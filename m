From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustPlatform` builds Rust Twice at different versions
Date: Tue, 16 Jun 2015 19:38:35 +0000
Message-ID: <7969.c112542043@nixpkgs.nixlore.dev>
In-Reply-To: <7969@nixpkgs.nixlore.dev>
References: <7969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7969#issuecomment-112542043
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Once Rust 1.1 is released, Cargo will support the stable channel so we'll be able to fix this.
See rust-lang/cargo#1712
