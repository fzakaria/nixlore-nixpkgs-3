From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 2.1.8 -> 2.1.9
Date: Thu, 26 Apr 2018 18:53:05 +0000
Message-ID: <39525.c384752423@nixpkgs.nixlore.dev>
In-Reply-To: <39525@nixpkgs.nixlore.dev>
References: <39525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39525#issuecomment-384752423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39525&attempt_id=7f46a8c9-52c8-401e-807a-a94e0075343e)

Attempted: tests.radicale

Partial log (click to expand)
```
radicale# [   37.378092] radicale[1561]: [7ff6b2b5d700] DEBUG: Sanitized path: '/.web/'
radicale# [   37.379480] radicale[1561]: [7ff6b2b5d700] INFO: Successful login: 'someuser'
radicale# [   37.380980] radicale[1561]: [7ff6b2b5d700] INFO: GET response status for '/.web/' in 0.013 seconds: 200 OK
radicale: exit status 0
test script finished in 39.40s
cleaning up
killing radicale (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/0bq5zf67lbn8q359zs20ck094ixxjc5d-vm-test-run-radicale
```
