From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPackages.clippy fails to compile: can't find crate fmt_macros
Date: Mon, 13 Jan 2020 08:52:01 +0000
Message-ID: <77358.c573562562@nixpkgs.nixlore.dev>
In-Reply-To: <77358@nixpkgs.nixlore.dev>
References: <77358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77358#issuecomment-573562562
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that #77529 allows `nix-build . -A clippy` to go through without an error.

I'll leave this issue open until #77529 is in `master`.
