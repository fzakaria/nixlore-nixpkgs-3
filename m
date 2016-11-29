From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updated rustBeta & rustNightly; renamed rustUnstable to rustNightly
Date: Tue, 29 Nov 2016 20:14:17 +0000
Message-ID: <20780.c263685227@nixpkgs.nixlore.dev>
In-Reply-To: <20780@nixpkgs.nixlore.dev>
References: <20780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20780#issuecomment-263685227
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 `rust-nightly-nix` uses `builtins.fetchurl` to fetch *todays* version of `rust-nightly` whic is inherently impure. Therefore I don't think it belongs into nixpkgs. The version from @qknight just provides a binary for a *fixed* binary redistributable of the compiler, which *is* pure.
