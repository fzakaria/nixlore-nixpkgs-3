From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Fri, 22 Feb 2019 08:19:01 +0000
Message-ID: <50866.c466312982@nixpkgs.nixlore.dev>
In-Reply-To: <50866@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#issuecomment-466312982
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can get rid of `$releaseDir` in this case I think:
https://github.com/NixOS/nixpkgs/compare/fa82ebccf66eef185d063d49a9e294a7a1e15d36...illegalprime:rust-cross#diff-2c7a7586fcf2d0d0d778bdddcf893a1bR124
