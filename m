From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Wed, 25 Apr 2018 14:06:35 +0000
Message-ID: <37252.c384299471@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-384299471
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I have just pushed a branch which does away with the in-file changes of `check-meta.nix` and gives you a type that can check derivation & meta fields: https://github.com/Profpatsch/nixpkgs/commit/7a2caa0d0a3cc99c02cc2b51293c852fb5992089

I intend to commit all improvements to that branch ([types-simple-standalone](https://github.com/NixOS/nixpkgs/compare/master...Profpatsch:types-simple-standalone)) first.
