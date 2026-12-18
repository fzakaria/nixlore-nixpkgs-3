From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-red: 5.0.11 -> 5.0.12
Date: Fri, 18 Dec 2026 18:50:29 +0000
Message-ID: <604339.c7850196600@nixpkgs.nixlore.dev>
In-Reply-To: <604339@nixpkgs.nixlore.dev>
References: <604339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604339#issuecomment-7850196600
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604339 --additional-package node-red.tests`
Commit: `77671ec1a2561fc0b2d5b4b9285d55c1f56709d7`

---
### `x86_64-linux`

  ✅ 1 test built:

- node-red.tests.node-red

  ✅ 1 package built:

- node-red

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- node-red.tests.node-red

  ✅ 1 package built:

- node-red

---

node-red.tests.node-red
<pre>    ^
  File &quot;/nix/store/7byszk117ra2gfb6xh76m956vdfz9kfx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 497, in systemctl
    return self.execute(self._systemctl_command(q, user))
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/7byszk117ra2gfb6xh76m956vdfz9kfx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 996, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/7byszk117ra2gfb6xh76m956vdfz9kfx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1285, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/7byszk117ra2gfb6xh76m956vdfz9kfx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1446, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>
