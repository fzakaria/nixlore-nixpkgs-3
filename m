From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl: apply upstream fix for locking race, minor cleanup
Date: Tue, 18 Sep 2018 23:33:42 +0000
Message-ID: <46870.c422593672@nixpkgs.nixlore.dev>
In-Reply-To: <46870@nixpkgs.nixlore.dev>
References: <46870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46870#issuecomment-422593672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46870&attempt_id=910adffb-bbcf-479e-83db-b380dd7db9ad)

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
/nix/store/8wzgwcji4pvy905s6vz66dpjj1zsfc26-nix-2.1.1
```
