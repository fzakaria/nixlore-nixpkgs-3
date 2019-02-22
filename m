From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Fri, 22 Feb 2019 06:23:27 +0000
Message-ID: <50866.c466287945@nixpkgs.nixlore.dev>
In-Reply-To: <50866@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#issuecomment-466287945
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this on the latest nixos-unstable and did the renaming for `target/release` as a postBuild hook, maybe it'll help:
https://github.com/NixOS/nixpkgs/compare/fa82ebccf66eef185d063d49a9e294a7a1e15d36...illegalprime:rust-cross
still testing but `fd` seems to build, `ripgrep` will build after #54510 i believe
