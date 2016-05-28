From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fails with cargo 0.10.0
Date: Sat, 28 May 2016 11:15:01 +0000
Message-ID: <15767.c222303294@nixpkgs.nixlore.dev>
In-Reply-To: <15767@nixpkgs.nixlore.dev>
References: <15767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15767#issuecomment-222303294
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note: Before merging I'd like to give https://github.com/rust-lang/cargo/pull/2361 a try and see if we can use it. Might be a cleaner and upstream-supported solution.
