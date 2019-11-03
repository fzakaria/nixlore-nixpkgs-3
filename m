From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use mrustc to bootstrap Rust compiler
Date: Sun, 03 Nov 2019 22:55:33 +0000
Message-ID: <72606.c549188032@nixpkgs.nixlore.dev>
In-Reply-To: <72606@nixpkgs.nixlore.dev>
References: <72606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72606#issuecomment-549188032
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/guix-mirror/guix/blob/7dadce383fc5f00b795c8fa1209033469731c14b/gnu/packages/rust.scm has a many-phase approach to building a recent rustc starting with mrustc
