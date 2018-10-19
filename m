From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefoxPackages.tor-browser: 7.5.6 -> 8.0.2
Date: Fri, 19 Oct 2018 19:42:43 +0000
Message-ID: <48715.c431477025@nixpkgs.nixlore.dev>
In-Reply-To: <48715@nixpkgs.nixlore.dev>
References: <48715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48715#issuecomment-431477025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48715&attempt_id=8891d4a3-3601-4920-b714-60342ee6bab7)

Attempted: firefoxPackages.firefox

Partial log (click to expand)
```
    |                                    ^^^^^^^^
    |
    = note: #[warn(unstable_name_collisions)] on by default
    = warning: once this method is added to the standard library, the ambiguity may cause an error or change in behavior!
    = note: for more information, see issue #48919 <https://github.com/rust-lang/rust/issues/48919>
    = help: call with fully qualified syntax `pulse::USecExt::to_bytes(...)` to keep using the current method

   Compiling toml v0.4.5
building of '/nix/store/7nnyvgxn51vx630sw9f6j36dl0kw87sq-firefox-unwrapped-62.0.3.drv' timed out after 3600 seconds
error: build of '/nix/store/7nnyvgxn51vx630sw9f6j36dl0kw87sq-firefox-unwrapped-62.0.3.drv' failed
```
