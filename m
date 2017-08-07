From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evaluation error in searx
Date: Mon, 07 Aug 2017 19:57:56 +0000
Message-ID: <28015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28015
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something isn't right about `searx`:

~~~
$ nix-env -qaP --json >/dev/null
derivation ‘searx-0.12.0’ has invalid meta attribute ‘override’
derivation ‘searx-0.12.0’ has invalid meta attribute ‘overrideDerivation’
~~~

This happens in f152749c9940cda448153aa4d36dcaea538af8b1 (and earlier).

Ping: @matejc @fpletz @profpatsch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28015
