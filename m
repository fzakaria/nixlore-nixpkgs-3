From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust build-support: fixing a compilation error in some crates
Date: Sat, 01 Dec 2018 19:47:36 +0000
Message-ID: <50452.c443453256@nixpkgs.nixlore.dev>
In-Reply-To: <50452@nixpkgs.nixlore.dev>
References: <50452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50452#issuecomment-443453256
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch-set as of yesterday works nicely, and I've used this patch set
in ofborg. We should probably merge it, and do wasm dev in a different
patch set?

On Sat, Dec 1, 2018 at 6:18 AM Pierre-Etienne Meunier <
notifications@github.com> wrote:

> I'm currently tweaking this to try and compile Rust to WASM. This would be
> very cool, but doesn't work yet. When called with Cargo, Rustc generates
> perfect WASM. When called with Nix, Rustc does generate WASM, but it is not
> usable.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/50452#issuecomment-443419034>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAErrJs8d5so8hx6WTxxl7Mo7pzbaWLLks5u0mV7gaJpZM4YmJeS>
> .
>
