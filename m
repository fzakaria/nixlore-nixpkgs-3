From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb: Needs codesigning to work on darwin, which clashes with immutability
Date: Sat, 03 Sep 2022 14:56:39 +0000
Message-ID: <17406.c1236137276@nixpkgs.nixlore.dev>
In-Reply-To: <17406@nixpkgs.nixlore.dev>
References: <17406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17406#issuecomment-1236137276
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we add a package gdb_signed that it basically a wrapper with the snippet your wrote ? gdb will be immutable so it could fit in the binary cache and we have to build only a small derivation ?
