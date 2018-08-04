From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simp_le: 0.8.0 -> 0.9.0
Date: Sat, 04 Aug 2018 21:17:42 +0000
Message-ID: <44469.c410478167@nixpkgs.nixlore.dev>
In-Reply-To: <44469@nixpkgs.nixlore.dev>
References: <44469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44469#issuecomment-410478167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44469&attempt_id=6f86318c-cae9-436a-a213-1644ead5d4ca)

Attempted: tests.acme

Partial log (click to expand)
```
client: running command: sync
client: exit status 0
test script finished in 30.95s
cleaning up
killing letsencrypt (pid 600)
killing webserver (pid 618)
killing client (pid 635)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/im7lifn9nibn2aqzwkv9672vivgjdab3-vm-test-run-acme
```
