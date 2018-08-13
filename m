From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: allow patches to fix Cargo.lock
Date: Mon, 13 Aug 2018 12:58:33 +0000
Message-ID: <44967.c412509009@nixpkgs.nixlore.dev>
In-Reply-To: <44967@nixpkgs.nixlore.dev>
References: <44967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44967#issuecomment-412509009
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh :/ I had tested on a random Rust package, didn't think of testing on a patch-having Cargo package, sorry! Will open a new PR with a different name for the `patch` attribute :)

(BTW, it's kind of weird ofborg displayed 0 rebuilds for Darwin and Linux… it looks like it missed `racer`, among others?)
