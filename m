From: "Nukesor" <Nukesor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pueue
Date: Wed, 29 Jan 2020 19:49:14 +0000
Message-ID: <65723.c579929333@nixpkgs.nixlore.dev>
In-Reply-To: <65723@nixpkgs.nixlore.dev>
References: <65723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65723#issuecomment-579929333
X-GitHub-Login: Nukesor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis' pipeline failed on the old python version :D Totally forgot this still existed.
The Github Actions pipeline is working for both rust stable and nightly (just added a badge to the Readme)

I just looked at the Nixpkg rust section and it looks like there is an option to set the Rust version:
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#controlling-rust-version-inside-nix-shell

Also looked at the error you got there. It's indeed another feature that got stablilized in Rust v1.39.

Thanks for packaging this for NixOs. I'm kind of honored :)
