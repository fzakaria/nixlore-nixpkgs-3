From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: wrap bindgen to find header files in a nix-shell
Date: Tue, 28 Aug 2018 13:05:33 +0000
Message-ID: <45330.c416576571@nixpkgs.nixlore.dev>
In-Reply-To: <45330@nixpkgs.nixlore.dev>
References: <45330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45330#issuecomment-416576571
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get an error message, maybe you can clarify what happens:
```console
$ nix-review pr 45330
nix-shell> bindgen
error: header '-isystem' does not exist. # <- is this error supposed to happen?
thread 'main' panicked at 'Unable to generate bindings: ()', libcore/result.rs:945:5
note: Run with `RUST_BACKTRACE=1` for a backtrace.
```
