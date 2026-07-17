From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use mrustc to bootstrap Rust compiler
Date: Fri, 17 Jul 2026 19:29:55 +0000
Message-ID: <72606.c5006795458@nixpkgs.nixlore.dev>
In-Reply-To: <72606@nixpkgs.nixlore.dev>
References: <72606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72606#issuecomment-5006795458
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW my 3 y/o 7950x3D can build the regular top-level `rustc.passthru.unwrapped` with binary speed tuning, docs and everything in ~11min. That's still quite a fast CPU but "only" 2-3× faster than a 5800X at compilation. I would not be surprised if a 5800X could finish a trimmed build in a similar amount of time.
