From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rust: 1.22.1 -> 1.24.0
Date: Fri, 16 Feb 2018 10:00:13 +0000
Message-ID: <35030.c366192063@nixpkgs.nixlore.dev>
In-Reply-To: <35030@nixpkgs.nixlore.dev>
References: <35030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35030#issuecomment-366192063
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we will need to start installing `cargo` that is compiled with the `rustc`. Cargo does not ship anymore a `Cargo.lock` file, the file can only be found in the `rustc` repo.
