From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Fix CVE-2018-17082 (release-18.09)
Date: Sat, 17 Nov 2018 15:33:53 +0000
Message-ID: <50505.c439625665@nixpkgs.nixlore.dev>
In-Reply-To: <50505@nixpkgs.nixlore.dev>
References: <50505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50505#issuecomment-439625665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50505&attempt_id=deca718c-cd8d-4f7e-815d-19da4a1b4d75)

Attempted: tests.owncloud, tests.elk

Partial log (click to expand)
```
web: exit status 1
syncing
web: running command: sync
web: exit status 0
test script finished in 36.51s
cleaning up
killing web (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/hmhnr8pmww9yjj9hpa28qc1ahpzs0wz9-vm-test-run-owncloud
```
