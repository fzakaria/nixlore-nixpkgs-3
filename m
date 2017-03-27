From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge LLVM 4.0 Darwin stdenv
Date: Mon, 27 Mar 2017 16:54:26 +0000
Message-ID: <24294.c289514870@nixpkgs.nixlore.dev>
In-Reply-To: <24294@nixpkgs.nixlore.dev>
References: <24294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24294#issuecomment-289514870
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `rustc`, see https://github.com/rust-lang/rust/issues/37609. For now I'll point `rustc` at LLVM 3.9, since that appears to be working fine (build still hasn't finished but looks like it's moving as expected).
