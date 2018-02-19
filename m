From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: bump for minor fix to unbreak seccomp builds
Date: Mon, 19 Feb 2018 19:10:10 +0000
Message-ID: <35193.c366780485@nixpkgs.nixlore.dev>
In-Reply-To: <35193@nixpkgs.nixlore.dev>
References: <35193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35193#issuecomment-366780485
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35193&attempt_id=76d49ae4-34e8-44d8-ba53-41a55727ada1)

Partial log (click to expand)
```
running test tests/fetchGit.sh... [SKIP]
running test tests/fetchMercurial.sh... [SKIP]
running test tests/signing.sh... [PASS]
running test tests/run.sh... [PASS]
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
All tests succeeded
/nix/store/xp8cy89d1r2zfi08m32crky59lzn7i4i-nix-2.0pre5968_a6c0b773
```
