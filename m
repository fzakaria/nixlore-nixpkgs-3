From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust: "error: failed to load source for a dependency on ..."
Date: Thu, 24 Nov 2016 02:25:34 +0000
Message-ID: <19489.c262675862@nixpkgs.nixlore.dev>
In-Reply-To: <19489@nixpkgs.nixlore.dev>
References: <19489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19489#issuecomment-262675862
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our solution is to remove cargo, there is too much cognitive dissonance going on between nix and cargo. This is a very annoying problem.
