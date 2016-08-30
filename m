From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build rustc{Beta,Unstable} on Hydra?
Date: Tue, 30 Aug 2016 08:11:34 +0000
Message-ID: <18111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18111
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now it's still quite common to use `rustUnstable.rustc` for Rust development as many nice features (most notably procedural macros) are only enabled there at the moment. 

Users have shown interest for binary-substitutes for rustc, and I can fully understand that you don't want to wait ~4 hours for a `rustc` build.

Is there a process or someone to ask if we can add these packages to the Hydra build? The builds take quite some time, so I'd rather not do it without discussing it first.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18111
