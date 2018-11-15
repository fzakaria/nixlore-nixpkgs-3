From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: enable pie hardening with musl
Date: Thu, 15 Nov 2018 17:20:35 +0000
Message-ID: <49704.c439119817@nixpkgs.nixlore.dev>
In-Reply-To: <49704@nixpkgs.nixlore.dev>
References: <49704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49704#issuecomment-439119817
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibc is just an addition to hardeningDisable, ghc is a bit trickier.  Currently testing this: https://github.com/dtzWill/nixpkgs/commit/0caf0a39fec296df9e59dfa368c72a5d3703317f (will report back in an hour or however long ghc takes :P).
