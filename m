From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use mrustc to bootstrap Rust compiler
Date: Sat, 02 Nov 2019 18:11:41 +0000
Message-ID: <72606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72606
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[mrustc](https://github.com/thepowersgang/mrustc) is a minimal Rust compiler that can compile rustc and cargo 1.19 and 1.29, which can replace our binary bootstrap compiler and give a trusted root to the bootstrap chain.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72606
