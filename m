From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.41 -> 1.42
Date: Mon, 30 Mar 2020 10:46:20 +0000
Message-ID: <82881.c605926148@nixpkgs.nixlore.dev>
In-Reply-To: <82881@nixpkgs.nixlore.dev>
References: <82881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82881#issuecomment-605926148
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: The removed patch has been merged in [rust-lang/rust#69381](https://github.com/rust-lang/rust/pull/69381)

@kevincox fwiw, this PR would have caused a regression, because while the patch was merged into Rust master, it was not in this release.
