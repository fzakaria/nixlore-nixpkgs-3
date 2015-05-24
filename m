From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustPlatform` builds Rust Twice at different versions
Date: Sun, 24 May 2015 12:55:38 +0000
Message-ID: <7969.c105012849@nixpkgs.nixlore.dev>
In-Reply-To: <7969@nixpkgs.nixlore.dev>
References: <7969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7969#issuecomment-105012849
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having re-read your comment, just to make it clear: `cargo` _really_ needs to be built with a nightly version of `rustc`, as it will fail to build otherwise.

I don't think we can fix this on our side, you'd have to talk with the `cargo` developers to fix that issue...
