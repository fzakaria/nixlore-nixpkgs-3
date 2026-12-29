From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cxxbridge` related build failure: `taskwarrior3` & `katvan`
Date: Tue, 29 Dec 2026 11:31:21 +0000
Message-ID: <608140.c8184035792@nixpkgs.nixlore.dev>
In-Reply-To: <608140@nixpkgs.nixlore.dev>
References: <608140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608140#issuecomment-8184035792
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229113121.tjLxmSgtiPeYvJGDwKvdlX-gWq2ZTWESRZtSgx4tIR4@z>

Created an upstream issue:

- https://github.com/rust-lang/cargo/issues/17998

Here's a nixpkgs PR fixing this issue for `taskwarrior3` and `katvan` that share this exact same problem:

- https://github.com/NixOS/nixpkgs/pull/608888
