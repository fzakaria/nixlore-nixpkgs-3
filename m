From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package MirageOS
Date: Sat, 10 Oct 2020 19:20:53 +0000
Message-ID: <23955.c706598718@nixpkgs.nixlore.dev>
In-Reply-To: <23955@nixpkgs.nixlore.dev>
References: <23955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23955#issuecomment-706598718
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! I've long wanted to see something along these lines. That would be @hannesm?

Another thing I've long term wanted to see was replacing the few C bits (Solo5, OCaml) with Rust, and coincidentally enough, we're just in the midst of getting better bare metal Rust cross compilation support thanks to @aaronjanse's work for [Redox](https://www.redox-os.org/).

Typically the more obscure toolchains need to be wrangled, the brighter Nix shines, so I figured something like that would be a good opportunity to show of Nix.
