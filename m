From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cram: fix tests
Date: Tue, 20 Feb 2018 19:41:21 +0000
Message-ID: <35191.c367095035@nixpkgs.nixlore.dev>
In-Reply-To: <35191@nixpkgs.nixlore.dev>
References: <35191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35191#issuecomment-367095035
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35191&attempt_id=89f5e222-5cca-4d7e-932e-d5b26084d0dd)

Partial log (click to expand)
```
checking for references to /build in /nix/store/hihq6w15x4d9p7j9sf050bchgg0rb491-python3.6-cram-0.7...
wrapping `/nix/store/hihq6w15x4d9p7j9sf050bchgg0rb491-python3.6-cram-0.7/bin/cram'...
running install tests
running install tests
..s...ss...
# Ran 11 tests, 3 skipped, 0 failed.
..s...ss...
# Ran 11 tests, 3 skipped, 0 failed.
/nix/store/lzx63bw6r56503w3ry7ql6g06v61i6sl-python2.7-cram-0.7
/nix/store/hihq6w15x4d9p7j9sf050bchgg0rb491-python3.6-cram-0.7
```
