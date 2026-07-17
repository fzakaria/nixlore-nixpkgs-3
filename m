From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use mrustc to bootstrap Rust compiler
Date: Fri, 17 Jul 2026 20:50:39 +0000
Message-ID: <72606.c5007363982@nixpkgs.nixlore.dev>
In-Reply-To: <72606@nixpkgs.nixlore.dev>
References: <72606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72606#issuecomment-5007363982
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's using a binary rustc that is optimized(the one downloaded from rust-lang.org), so I imagine that building rustc with a non-optimized previous rustc may change the results(not that I know how much the impact would be, it's still something to keep in mind)
