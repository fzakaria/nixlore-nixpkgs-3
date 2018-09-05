From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/opensmtpd: prevent non-deterministic failure
Date: Wed, 05 Sep 2018 06:43:22 +0000
Message-ID: <46071.c418617239@nixpkgs.nixlore.dev>
In-Reply-To: <46071@nixpkgs.nixlore.dev>
References: <46071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46071#issuecomment-418617239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46071&attempt_id=e1b8e268-12d7-4e7b-928e-e730ddfad6d6)

Attempted: tests.opensmtpd

Partial log (click to expand)
```
smtp2: running command: sync
smtp2: exit status 0
test script finished in 26.26s
cleaning up
killing smtp1 (pid 597)
killing client (pid 609)
killing smtp2 (pid 621)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/7w9cpx44v0lnw26f1vqbpyyzq6pdyax9-vm-test-run-opensmtpd
```
