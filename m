From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add support for Rust / Cargo packaging
Date: Thu, 23 Apr 2015 01:11:33 +0000
Message-ID: <7501.c95380043@nixpkgs.nixlore.dev>
In-Reply-To: <7501@nixpkgs.nixlore.dev>
References: <7501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7501#issuecomment-95380043
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar Which rust snapshot do you mean? I thought that the `rustc` snapshot is needed to build `rustc` itself (in the same way that `cargoSnapshot` is needed to build `cargo`). So I don't see how we can drop it?
