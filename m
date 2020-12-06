From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Sun, 06 Dec 2020 08:49:38 +0000
Message-ID: <71195.c739473827@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-739473827
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try Rust 1.47 from nixpkgs [24eb3f8](https://github.com/NixOS/nixpkgs/commit/24eb3f87fc610f18de7076aee7c5a84ac5591e3e)

@petabyteboy using rust 1.47 works, thanks. Though I haven't used it to build `openssl`. Using latest nixpkgs, I got an error in LLVM build.
