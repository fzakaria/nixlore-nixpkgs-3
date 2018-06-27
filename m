From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm4: unconditionally set triples, not just on musl.
Date: Wed, 27 Jun 2018 15:02:24 +0000
Message-ID: <42456.c400705301@nixpkgs.nixlore.dev>
In-Reply-To: <42456@nixpkgs.nixlore.dev>
References: <42456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42456#issuecomment-400705301
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well seems to have worked for llvm 3.8, 3.9--or at least no obvious fires were started as a result :).

Darwin looks good: https://hydra.nixos.org/build/76526688 (might not be first build containing change, but look at log to see we're setting triples as expected and such).

Let's try 4!
