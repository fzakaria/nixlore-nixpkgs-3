From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.37.0 -> 1.38.0
Date: Sun, 29 Sep 2019 17:11:43 +0000
Message-ID: <69534.c536321582@nixpkgs.nixlore.dev>
In-Reply-To: <69534@nixpkgs.nixlore.dev>
References: <69534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69534#issuecomment-536321582
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the [offending line](https://github.com/NixOS/nixpkgs/blob/9c0968fd8103a32b05c72d8137e6d9e388a86a7e/pkgs/development/compilers/rust/rustc.nix#L147:L148) fixes the build for me on MacOS.
