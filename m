From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.82 -> 1.5.17
Date: Fri, 24 Aug 2018 23:51:34 +0000
Message-ID: <45614.c415910475@nixpkgs.nixlore.dev>
In-Reply-To: <45614@nixpkgs.nixlore.dev>
References: <45614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45614#issuecomment-415910475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45614&attempt_id=2ad148da-bc32-4c43-ae1d-b8f9cb79ebaa)

Attempted: nix

The following builds were skipped because they don't evaluate on x86_64-darwin: osquery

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
/nix/store/75mkqhax2nxbs0v4fs81mry8qph8iy5f-nix-2.0.4
```
