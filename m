From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo: problem with CA certificates
Date: Sat, 18 Jul 2015 09:30:39 +0000
Message-ID: <8872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8872
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `15.06pre65267.6ad8fab (Dingo)` and `cargo 0.3.0 (a2dd2ac 2015-06-24) (built 2015-07-17)` leads to this error:

```
cargo test --verbose                                                                                        
 Downloading libc v0.1.8
Unable to get packages from source

Caused by:
  Failed to download package `libc v0.1.8` from https://crates.io/api/v1/crates/libc/0.1.8/download

Caused by:
  Peer certificate cannot be authenticated with given CA certificates
```

What can I do?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8872
