From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Rust] How to package crate without Cargo.lock
Date: Tue, 10 Oct 2017 21:15:09 +0000
Message-ID: <29981.c335610359@nixpkgs.nixlore.dev>
In-Reply-To: <29981@nixpkgs.nixlore.dev>
References: <29981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29981#issuecomment-335610359
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about passing a patched `src` to `buildRustPackage`, you can make it another derivation where you add a `Cargo.lock` file.
