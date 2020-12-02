From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Wed, 02 Dec 2020 22:04:09 +0000
Message-ID: <71195.c737523403@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-737523403
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy do you have any code example on how to use that to make `buildRustPackage` works for musl target? do we need to compile `rustc` using `musl` target? Right now I'm using `rustc` from `nixpkgs-mozilla`.
