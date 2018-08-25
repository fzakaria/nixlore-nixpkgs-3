From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Sat, 25 Aug 2018 15:57:38 +0000
Message-ID: <44340.c415978769@nixpkgs.nixlore.dev>
In-Reply-To: <44340@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#issuecomment-415978769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44340&attempt_id=0ab8dd9a-9dc8-43fc-a0c1-2789ac839dea)

Attempted: tests.elk.ELK-5, tests.elk.ELK-6

Partial log (click to expand)
```
one: running command: cat /tmp/logstash.out | grep flowers
one# cat: /tmp/logstash.out: No such file or directory
one: exit status 1
one: running command: cat /tmp/logstash.out | grep flowers
one# cat: /tmp/logstash.out: No such file or directory
one: exit status 1
one: running command: cat /tmp/logstash.out | grep flowers
one# cat: /tmp/logstash.out: No such file or directory
building of '/nix/store/q5wv95vqb8bifpzyz0qvcvb78r5vddi8-vm-test-run-ELK-5.drv' timed out after 1800 seconds
error: build of '/nix/store/mp71gw6kysf1y7nilnnvz5gq70dyh7di-vm-test-run-ELK-6.drv', '/nix/store/q5wv95vqb8bifpzyz0qvcvb78r5vddi8-vm-test-run-ELK-5.drv' failed
```
