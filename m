From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Mon, 07 Dec 2015 15:34:44 +0000
Message-ID: <8186.c162559636@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-162559636
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman Okay, so I forked `capnpc-rust` to `fractalide/capnpc-rust`, added the `Cargo.lock` and I still get the error. (https://github.com/fractalide/capnpc-rust/blob/master/Cargo.lock). What gives?
