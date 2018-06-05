From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: s-tar causes evaluation errors
Date: Tue, 05 Jun 2018 10:53:45 +0000
Message-ID: <41479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41479
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`s-tar` from https://github.com/NixOS/nixpkgs/pull/40771 causes evaluation errors in `master` @ 1d1a4bfb392c7d5d2ca5e0ccd66624b7c9f3aa7e (and before):

~~~
$ nix-env -qaP --xml --meta 2>&1 >/dev/null
derivation 's-tar-1.5.3' has invalid meta attribute 'override'
derivation 's-tar-1.5.3' has invalid meta attribute 'overrideDerivation'
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41479
