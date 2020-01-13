From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPackages.clippy fails to compile: can't find crate fmt_macros
Date: Mon, 13 Jan 2020 07:51:19 +0000
Message-ID: <77358.c573544386@nixpkgs.nixlore.dev>
In-Reply-To: <77358@nixpkgs.nixlore.dev>
References: <77358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77358#issuecomment-573544386
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to build `clippy` by adding `--enable-extended` and `--tools=clippy` to the rustc build arguments. That could be one way of getting clippy built.

Currently testing whether https://github.com/NixOS/nixpkgs/pull/77529 simply fixes this issue.
