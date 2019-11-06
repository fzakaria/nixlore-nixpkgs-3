From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/cassandra: Port test to python
Date: Wed, 06 Nov 2019 15:05:59 +0000
Message-ID: <72897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72897
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change
#72828

###### Things done
`nix-build nixos/tests/cassandra.nix` prints

```
...
(109.46 seconds)
(130.68 seconds)
(359.99 seconds)
9 out of 9 tests succeeded
test script finished in 360.14s
cleaning up
killing cass0 (pid 22390)
killing cass1 (pid 22503)
killing cass2 (pid 22589)
(0.01 seconds)
/nix/store/j3ilad34hsp88m8zxsd5lz1nxcf8a19r-vm-test-run-cassandra-ci
```

###### Notify maintainers

cc myself

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72897
base-commit: 1e7ddf233a5c85ec2a49b8bdabf57ca0c028c9ac
