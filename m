From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate can cause huge closures
Date: Thu, 05 Sep 2019 16:52:10 +0000
Message-ID: <53026.c528458904@nixpkgs.nixlore.dev>
In-Reply-To: <53026@nixpkgs.nixlore.dev>
References: <53026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53026#issuecomment-528458904
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might something like [cargo-udeps](https://crates.io/crates/cargo-udeps) help any?
Not sure what the current status quo is in terms of utilizing extra tools outside of Nix for cases such as this.
