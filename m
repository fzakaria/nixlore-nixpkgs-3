From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust support for vimPlugins.youcompleteme
Date: Mon, 15 Feb 2016 17:19:19 +0000
Message-ID: <12330.c184310693@nixpkgs.nixlore.dev>
In-Reply-To: <12330@nixpkgs.nixlore.dev>
References: <12330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-184310693
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay... :cry: 

```
   Compiling libracerd v0.1.0 (file:///tmp/nix-build-racerd-0.1.1.drv-0/racerd-9b63607132ab7f9aa32eb85eb45707c1b8f70990-src)
tests/lib.rs:15:38: 15:59 error: environment variable `RUST_SRC_PATH` not defined
tests/lib.rs:15 const _RUST_SRC_PATH: &'static str = env!("RUST_SRC_PATH");
                                                     ^~~~~~~~~~~~~~~~~~~~~
error: aborting due to previous error
Build failed, waiting for other jobs to finish...
Could not compile `libracerd`.
```

after 2 H of compiling things.
