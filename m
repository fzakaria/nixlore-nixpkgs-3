From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.8 -> 8.0.0
Date: Tue, 16 Oct 2018 16:44:56 +0000
Message-ID: <48560.c430310616@nixpkgs.nixlore.dev>
In-Reply-To: <48560@nixpkgs.nixlore.dev>
References: <48560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48560#issuecomment-430310616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48560&attempt_id=1c2cd40c-9646-4d95-8f1b-8a2799572a77)

Attempted: nix

Partial log (click to expand)
```
running test tests/signing.sh... [PASS]
running test tests/run.sh... [PASS]
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
running test tests/search.sh... [PASS]
running test tests/nix-copy-ssh.sh... [PASS]
All tests succeeded
/nix/store/58y4nycyij2d8lzmnzxv0a45swn218g8-nix-2.1.3
```
