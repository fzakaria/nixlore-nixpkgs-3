From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo: problem with CA certificates
Date: Sat, 18 Jul 2015 09:50:36 +0000
Message-ID: <8872.c122523384@nixpkgs.nixlore.dev>
In-Reply-To: <8872@nixpkgs.nixlore.dev>
References: <8872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8872#issuecomment-122523384
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. It seems to be related to https://github.com/rust-lang/cargo/issues/976.
@sjmackenzie & @telotortium  are you able to run `cargo v0.3.0` with `rustc v1.1.0`?
