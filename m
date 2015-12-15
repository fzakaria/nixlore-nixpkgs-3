From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Tue, 15 Dec 2015 16:17:36 +0000
Message-ID: <8186.c164814546@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-164814546
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Given that every component is a library would it not be safe just to do this:

https://github.com/sjmackenzie/components/commit/9a57471d679f9cb670d4d5b85055d559c3e24627

(Basically I've copied out the Rust specific stuff into a separate repo so that we can quickly bump the `rustRegistry` if we need to. (and do things like the above commit))
