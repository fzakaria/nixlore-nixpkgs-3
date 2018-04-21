From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] pijul: 0.8.0 -> 0.10.0
Date: Sat, 21 Apr 2018 15:59:19 +0000
Message-ID: <39287.c383308679@nixpkgs.nixlore.dev>
In-Reply-To: <39287@nixpkgs.nixlore.dev>
References: <39287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39287#issuecomment-383308679
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an official Cargo.lock file, you said it had a conflict. Pushing a patch that fixes that conflict would be more useful than creating a potentially different Cargo.lock.

Carnix is smarter than `buildRustPackage`, because it reuses other crates that might have been built on the same system, instead of rebuilding the universe from scratch.
