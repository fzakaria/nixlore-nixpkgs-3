From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chit: 0.1.14 -> 0.1.15
Date: Sun, 20 Oct 2019 16:57:19 +0000
Message-ID: <71403.r304267694@nixpkgs.nixlore.dev>
In-Reply-To: <71403@nixpkgs.nixlore.dev>
References: <71403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71403#pullrequestreview-304267694
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 71403` [1](https://github.com/Mic92/nix-review)

  1 package were build:
- chit

---
```console
$ ./results/chit/bin/chit --version
chit 0.1.15

$ ./results/chit/bin/chit -c rustls
Searching for rustls...
─rustls──────────────────────────────────────
Rustls is a modern TLS library written in
Rust.

Rating: 🌟 🌟 🌟 🌟 🌟 
Total downloads: 813517
Recent downloads: 265558
Latest version: 0.16.0 (2019-08-10)
Docs: None specified in Cargo.toml
Repository: https://github.com/ctz/rustls
Crates.io: https://crates.io/crates/rustls
License: Apache-2.0/ISC/MIT
Crate size: 319 kB
Alternatives: None listed - Know one? Make a PR!
Keywords: 
Categories: cryptography, network-programming
Owner: ctz
─────────────────────────────────────────────

```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
