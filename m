From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm: add as temporary alias to proglodyte-wasm
Date: Mon, 22 Oct 2018 09:25:00 +0000
Message-ID: <48444.c431783916@nixpkgs.nixlore.dev>
In-Reply-To: <48444@nixpkgs.nixlore.dev>
References: <48444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48444#issuecomment-431783916
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sounds like the tarball job denies warnings. A bit of digging showed it's due to `nix-env -qa` displaying all these warnings. I opened https://github.com/NixOS/nixpkgs/pull/48810 (already cherry-picked on master, don't know what GitHub currently shows :)), doing what other packages appear to do: just rename and add a line to release notes. Kind of sad we don't have a better deprecation mechanism, though :/
