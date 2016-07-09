From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] Rust: 1.9.0 -> 1.10.0
Date: Sat, 09 Jul 2016 23:05:33 +0000
Message-ID: <16807.c231560689@nixpkgs.nixlore.dev>
In-Reply-To: <16807@nixpkgs.nixlore.dev>
References: <16807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16807#issuecomment-231560689
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dvc94ch 

Ah, I didn't realize that Cargo is on crates.io, but since it is, all is good!

Regarding the longer term things, https://github.com/rust-lang/rfcs/pull/1133 is my (soon to be rewritten) grand plan for making Cargo (optionally) not rely on rustc lib finding hacks. One step closer to simplicity.
