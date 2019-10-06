From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions for local haskell packages don't seem to work
Date: Sun, 06 Oct 2019 00:44:07 +0000
Message-ID: <55969.c538701281@nixpkgs.nixlore.dev>
In-Reply-To: <55969@nixpkgs.nixlore.dev>
References: <55969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55969#issuecomment-538701281
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build` still very WIP MVP, and for today not really replacing `nix-build`, or in nearest time for the majority. And `nix build` has no docs.

No wonder you confused by `nix-build` and `nix build`. It is also logical that latter is a successor. And it is a successor, but WIP.

In Nix world it is a definitive tendency (was a really strong trend) to shadow and overload everything. There were such contributors that overloaded everything you know with everything else, they never cared that only they know and follow their stylem, what they overload with what. In `nixpkgs` I consider that rewriting a very bad code style. In tooling, it is much more understandable situation. Thou that feature probably should had some 0.x version, `new-*` addition, like done in Cabal, or was done in Docker long ago, or WIP or beta mark somewhere, at least inside `--help`.
Because `nix build --help` not helping with information me also.
