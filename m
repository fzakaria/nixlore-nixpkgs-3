From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustPlatform` builds Rust Twice at different versions
Date: Sun, 24 May 2015 13:08:54 +0000
Message-ID: <7969.c105014731@nixpkgs.nixlore.dev>
In-Reply-To: <7969@nixpkgs.nixlore.dev>
References: <7969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7969#issuecomment-105014731
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Also, assuming you haven't modified any derivation that `rustc` depends on, eventually `hydra.nixos.org` will catch up and Nix will be able to transparently download pre-built `rustc`binaries, so you won't have to build them yourself...
