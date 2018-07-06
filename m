From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: use boehmgc with enableLargeConfig = true
Date: Fri, 06 Jul 2018 11:52:49 +0000
Message-ID: <43021.c403011921@nixpkgs.nixlore.dev>
In-Reply-To: <43021@nixpkgs.nixlore.dev>
References: <43021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43021#issuecomment-403011921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43021&attempt_id=81f0dccc-945d-4b38-ae05-a270aecac82a)

Attempted: nix

Partial log (click to expand)
```
running test tests/signing.sh... [PASS]
running test tests/run.sh... [PASS]
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
All tests succeeded
warning: rewriting hashes in '/nix/store/jdrmgnhpbchpdhixg39ggwbxzqaq8i7z-nix-2.0.4-dev'; cross fingers
warning: rewriting hashes in '/nix/store/hhf1wqs9r8g70qnjwvhqpj21yyqylx3i-nix-2.0.4'; cross fingers
/nix/store/hhf1wqs9r8g70qnjwvhqpj21yyqylx3i-nix-2.0.4
```
